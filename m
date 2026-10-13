From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages: add riscv64-linux support
Date: Tue, 13 Oct 2026 15:39:14 +0000
Message-ID: <557475.rc4260749070@nixpkgs.nixlore.dev>
In-Reply-To: <557475.patch.6f5ef0998ecc@nixpkgs.nixlore.dev>
References: <557475@nixpkgs.nixlore.dev> <557475.patch.6f5ef0998ecc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557475#discussion_r4260749070
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/9.0/releases.nix b/pkgs/development/compilers/dotnet/9.0/releases.nix
> @@ -446,6 +452,10 @@ rec {
> [...]
>      version = "9.0.20";
>      srcs = {
> +      linux-riscv64 = {
> +        url = "https://github.com/liberodark/dotnet_riscv/releases/download/9.0.120/dotnet-sdk-9.0.120-linux-riscv64.tar.gz";
> +        hash = "sha512-qbSFjTAQMOPKCla5J3jTVzqmpWWXoWIUWkTphzgE1chO9sk9+GMhYtenWF2V35U7UrwKOa/qPcc538XAYHyrpg==";
> +      };
>        linux-arm = {
>          url = "https://builds.dotnet.microsoft.com/dotnet/Runtime/9.0.20/dotnet-runtime-9.0.20-linux-arm.tar.gz";

runtime vs sdk again
