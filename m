From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: Add Canokey and Ceph support by default in the full QEMU package
Date: Mon, 27 Apr 2026 21:59:11 +0000
Message-ID: <514045.c4330713491@nixpkgs.nixlore.dev>
In-Reply-To: <514045@nixpkgs.nixlore.dev>
References: <514045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514045#issuecomment-4330713491
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's an interesting analysis from @philiptaron but I truly wonder what is the threat model here. U2F emulation more than often really occur in testing and development scenarios.

I doubt people would do production workloads like this.
