From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 10.2.2 -> 11.0.0
Date: Sun, 16 Aug 2026 10:15:34 +0000
Message-ID: <502485.c5306920690@nixpkgs.nixlore.dev>
In-Reply-To: <502485@nixpkgs.nixlore.dev>
References: <502485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502485#issuecomment-5306920690
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `qemu_xen` (`qemu-system-i386`) still functions, LGTM.

In hindsight I probably should've ran a full `xtf` suite, as it appears 11.0.0 removed an old alias for Xen HVM machines that is used by some toolstacks, like libvirt. I didn't catch this in my testing as libxl [no longer uses](https://lists.xenproject.org/archives/html/xen-devel/2023-02/msg01049.html) `xenfv`.

I've opened #553275 to include [this patch](https://www.mail-archive.com/qemu-devel@nongnu.org/msg1212882.html).
