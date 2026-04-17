From: "Blooym" <Blooym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: remove runtime package dependencies
Date: Fri, 17 Apr 2026 17:10:37 +0000
Message-ID: <510960.rc3102002557@nixpkgs.nixlore.dev>
In-Reply-To: <510960.patch.6f22328da48a@nixpkgs.nixlore.dev>
References: <510960@nixpkgs.nixlore.dev> <510960.patch.6f22328da48a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510960#discussion_r3102002557
X-GitHub-Login: Blooym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xi/xivlauncher/package.nix b/pkgs/by-name/xi/xivlauncher/package.nix
> @@ -50,8 +50,15 @@ buildDotnetModule rec {
>    nugetDeps = ./deps.json; # File generated with `nix-build -A xivlauncher.passthru.fetch-deps`
>  
>    # please do not unpin these even if they match the defaults, xivlauncher is sensitive to .NET versions
> -  dotnet-sdk = dotnetCorePackages.sdk_10_0;
> -  dotnet-runtime = dotnetCorePackages.runtime_10_0;

Will the runtime be equal to the selected SDK regardless if left unset? I know at one point we explicitly set it due to build problems
