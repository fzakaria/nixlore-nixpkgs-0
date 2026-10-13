From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages: add riscv64-linux support
Date: Tue, 13 Oct 2026 16:34:16 +0000
Message-ID: <557475.rc4261335377@nixpkgs.nixlore.dev>
In-Reply-To: <557475.rc4260729676@nixpkgs.nixlore.dev>
References: <557475@nixpkgs.nixlore.dev> <557475.rc4260729676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557475#discussion_r4261335377
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/10.0/releases.nix b/pkgs/development/compilers/dotnet/10.0/releases.nix
> @@ -468,6 +470,10 @@ rec {
>    aspnetcore_10_0 = buildAspNetCore {
>      version = "10.0.12";
>      srcs = {
> +      linux-riscv64 = {
> +        url = "https://github.com/liberodark/dotnet_riscv/releases/download/10.0.111/dotnet-sdk-10.0.111-linux-riscv64.tar.gz";

Hi,

Yes, that's perfectly normal; I just rebased, but I haven't had time to get back to the PR yet.
PS : That applies to all your comments.
I will come back to them shortly with @corngood change.

Best Regards
