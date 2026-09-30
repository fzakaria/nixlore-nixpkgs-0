From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages_{8..11}: add support for cross compilation
Date: Wed, 30 Sep 2026 11:11:14 +0000
Message-ID: <564606.rc4143910731@nixpkgs.nixlore.dev>
In-Reply-To: <564606.rc4109169342@nixpkgs.nixlore.dev>
References: <564606@nixpkgs.nixlore.dev> <564606.rc4109169342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564606#discussion_r4143910731
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
> @@ -550,6 +578,7 @@ stdenv.mkDerivation {
>      platforms = [
>        "x86_64-linux"
>        "aarch64-linux"
> +      "riscv64-linux"

I've left this out for now, but I'll make sure it builds with `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1` and follow up with another PR for riscv64 stuff.
