From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_picolibc:_1.8.9-2_=E2=86=92_1.8.12-1;_add_maint?= =?utf-8?q?ainer?=
Date: Sun, 02 Aug 2026 22:53:02 +0000
Message-ID: <539970.c5160732565@nixpkgs.nixlore.dev>
In-Reply-To: <539970@nixpkgs.nixlore.dev>
References: <539970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539970#issuecomment-5160732565
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm assuming you've tested the new targets with emulators?

No. I tried using `binfmt` but that was going to recompile the world & not sure how to easily set up QEMU to do it. I did however test everything with `pkgs.pkgsCross`—which caught a lot of bugs.
