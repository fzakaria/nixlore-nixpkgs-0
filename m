From: "cryptk" <cryptk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.1.1_=E2=86=92_7.2.0?=
Date: Wed, 11 Feb 2026 18:33:20 +0000
Message-ID: <484525.c3886205465@nixpkgs.nixlore.dev>
In-Reply-To: <484525@nixpkgs.nixlore.dev>
References: <484525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484525#issuecomment-3886205465
X-GitHub-Login: cryptk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm currently building ROCm 7.2.0 from [#484792](https://github.com/NixOS/nixpkgs/pull/484792),
> 
> Don't waste your resources on that! That one is definitely not going to succeed, haven't got it to a buildable state yet :c

Yeah, I got pretty far along with fixing issues with the PR until I got to a version mismatch between ROCm llvm being at 22.0.0 and the llvm that it's building from being at 22.1.0-rc2 from nixpkgs unstable. Working on the 7.1.1 build now, will report results over in the PR with those two patches.
