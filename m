From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.riscv64.buildPackages.bcrypt
Date: Fri, 16 Jan 2026 10:25:31 +0000
Message-ID: <480467.c3759301409@nixpkgs.nixlore.dev>
In-Reply-To: <480467@nixpkgs.nixlore.dev>
References: <480467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480467#issuecomment-3759301409
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to a48f11c5, and it seems to be fixed by https://github.com/NixOS/nixpkgs/pull/480005

(In particular for my use case, cross-compiled `image.repart` images rely on `buildPackages.black` at build time, which exhibits the bug)
