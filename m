From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naps2: set target framework to net10.0
Date: Tue, 18 Aug 2026 18:57:18 +0000
Message-ID: <554019.rc3807034498@nixpkgs.nixlore.dev>
In-Reply-To: <554019.patch.94bbaa0888e8@nixpkgs.nixlore.dev>
References: <554019@nixpkgs.nixlore.dev> <554019.patch.94bbaa0888e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554019#discussion_r3807034498
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/naps2/package.nix b/pkgs/by-name/na/naps2/package.nix
> @@ -34,8 +34,19 @@ buildDotnetModule rec {
>  
>    executables = [ "naps2" ];
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_10_0;
> -  dotnet-runtime = dotnetCorePackages.runtime_10_0;
> +  dotnet-sdk =

I know this is not very clear, but the idea is we're using runtime packages from 8+10 and targeting packages from 8.  I verified that this is the minimum needed to build.
