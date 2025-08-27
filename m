From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] scx.full: 1.0.14 -> 1.0.15
Date: Wed, 27 Aug 2025 10:10:38 +0000
Message-ID: <437169.rc2303488297@nixpkgs.nixlore.dev>
In-Reply-To: <437169.rc2301489110@nixpkgs.nixlore.dev>
References: <437169@nixpkgs.nixlore.dev> <437169.rc2301489110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437169#discussion_r2303488297
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
> @@ -47,7 +47,6 @@ rustPlatform.buildRustPackage {
>        "-C link-args=-lelf"
>        "-C link-args=-lz"
>        "-C link-args=-lzstd"
> -      "-L ${scx.cscheds.dev}/libbpf/src"

Looks good with `libbpf` vendored with cargo, thanks!
