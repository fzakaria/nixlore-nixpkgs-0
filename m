From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_linux-rt=5Flatest_6.6.112_=E2=86=92_6.18.1?=
Date: Wed, 17 Dec 2025 22:02:08 +0000
Message-ID: <470782.c3667384614@nixpkgs.nixlore.dev>
In-Reply-To: <470782@nixpkgs.nixlore.dev>
References: <470782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470782#issuecomment-3667384614
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So building linux_rt is only a matter of boot.kernelPatches = [{ structuredExtraConfig.PREEMPT_RT = lib.kernel.yes; }];, no?

It's a bit more than that, see https://github.com/NixOS/nixpkgs/pull/471091
