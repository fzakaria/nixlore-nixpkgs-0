From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: 3.24.6 -> 3.25.2; bulk upgrade of petsc related packages
Date: Tue, 23 Jun 2026 01:39:18 +0000
Message-ID: <519873.rc3456465694@nixpkgs.nixlore.dev>
In-Reply-To: <519873.rc3455347514@nixpkgs.nixlore.dev>
References: <519873@nixpkgs.nixlore.dev> <519873.rc3455347514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519873#discussion_r3456465694
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix

do install_check by linking with the installed petsc lib rather than the build-tree petsc lib, this avoid the test failure of ex100 on aarch64-darwin platform
