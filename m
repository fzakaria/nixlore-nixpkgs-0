From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Swap: Ensure directory existence before creating swapfile with dd
Date: Fri, 31 Oct 2025 07:59:01 +0000
Message-ID: <439965.c3471703034@nixpkgs.nixlore.dev>
In-Reply-To: <439965@nixpkgs.nixlore.dev>
References: <439965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439965#issuecomment-3471703034
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But i wonder (and this is more of a comment to the others) if we can simply replace this entire script with and x-systemd.mkswap flag in fstab??

@arianvp The `x-systemd.makefs` flag does work for swap devices in `fstab`, but it only *formats* a device, it won't create a swapfile.
