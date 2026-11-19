From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interlude: 0.7.28.2 -> 0.7.28.9
Date: Thu, 19 Nov 2026 18:51:08 +0000
Message-ID: <584776.rc4633505430@nixpkgs.nixlore.dev>
In-Reply-To: <584776.patch.8392e0e11c6a@nixpkgs.nixlore.dev>
References: <584776@nixpkgs.nixlore.dev> <584776.patch.8392e0e11c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584776#discussion_r4633505430
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interlude/package.nix b/pkgs/by-name/in/interlude/package.nix
> @@ -1,71 +1,73 @@
> [...]
> +  ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
> 
>    projectFile = "interlude/src/Interlude.fsproj";
>    nugetDeps = ./deps.json;
> -  dotnet-sdk = dotnetCorePackages.sdk_9_0;
> -  dotnet-runtime = dotnetCorePackages.runtime_9_0;
> +  dotnet-sdk = dotnetCorePackages.sdk_10_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_10_0;

not a big deal but technically `dotnet-runtime` is redundant since this would be the default from the sdk.
