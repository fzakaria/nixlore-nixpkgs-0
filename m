From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.riscv64.buildPackages.bcrypt
Date: Mon, 02 Feb 2026 10:46:18 +0000
Message-ID: <480467.c3834361601@nixpkgs.nixlore.dev>
In-Reply-To: <480467@nixpkgs.nixlore.dev>
References: <480467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480467#issuecomment-3834361601
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy FYI you can avoid waiting for #480005 to reach branch `master` and instead, cherry-pick this into branch `master` the following PR:

- https://github.com/NixOS/nixpkgs/pull/482863

This PR is the proper fix. And https://github.com/NixOS/nixpkgs/pull/480005 should be reverted, see:

- https://github.com/NixOS/nixpkgs/pull/482866
