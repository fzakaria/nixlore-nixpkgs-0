From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages: add riscv64-linux support
Date: Tue, 13 Oct 2026 15:38:32 +0000
Message-ID: <557475.rc4260741439@nixpkgs.nixlore.dev>
In-Reply-To: <557475.patch.6f5ef0998ecc@nixpkgs.nixlore.dev>
References: <557475@nixpkgs.nixlore.dev> <557475.patch.6f5ef0998ecc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557475#discussion_r4260741439
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/10.0/releases.nix b/pkgs/development/compilers/dotnet/10.0/releases.nix
> @@ -585,6 +595,10 @@ rec {
> [...]
>      version = "10.0.112";
>      srcs = {
> +      linux-riscv64 = {
> +        url = "https://github.com/liberodark/dotnet_riscv/releases/download/10.0.111/dotnet-sdk-10.0.111-linux-riscv64.tar.gz";
> +        hash = "sha512-+dA0vf63mVr1JREoVfK4c+qE8vgAdm/6jAFAyLGPiAPnbgUS8IjANEVolug/xPks3/bjpYEFx9+cRA3UWi0inA==";
> +      };
>        linux-arm = {
>          url = "https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.112/dotnet-sdk-10.0.112-linux-arm.tar.gz";

These looks similar, same source package type, but again slightly different versions `10.0.111` vs `10.0.112` ?
