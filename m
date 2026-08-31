From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages: add riscv64-linux support
Date: Mon, 31 Aug 2026 16:39:00 +0000
Message-ID: <557475.rc3896432765@nixpkgs.nixlore.dev>
In-Reply-To: <557475.rc3896282048@nixpkgs.nixlore.dev>
References: <557475@nixpkgs.nixlore.dev> <557475.rc3896282048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557475#discussion_r3896432765
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/9.0/releases.nix b/pkgs/development/compilers/dotnet/9.0/releases.nix
> @@ -525,6 +531,10 @@ rec {
>    sdk_9_0_1xx = buildNetSdk {
>      version = "9.0.120";
>      srcs = {
> +      linux-riscv64 = {
> +        url = "https://github.com/liberodark/dotnet_riscv/releases/download/9.0.120/dotnet-sdk-9.0.120-linux-riscv64.tar.gz";
> +        hash = "sha512-qbSFjTAQMOPKCla5J3jTVzqmpWWXoWIUWkTphzgE1chO9sk9+GMhYtenWF2V35U7UrwKOa/qPcc538XAYHyrpg==";
> +      };

Hi,

I had missed that `sdk_9_0.runtime` is fixed now, thank you for pointing that.

Best Regards
