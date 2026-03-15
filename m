From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] recyclarr: 7.4.1 -> 8.5.1
Date: Sun, 15 Mar 2026 11:35:43 +0000
Message-ID: <493140.rc2936626581@nixpkgs.nixlore.dev>
In-Reply-To: <493140.patch.a4ade3df44b8@nixpkgs.nixlore.dev>
References: <493140@nixpkgs.nixlore.dev> <493140.patch.a4ade3df44b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493140#discussion_r2936626581
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recyclarr/package.nix b/pkgs/by-name/re/recyclarr/package.nix
> @@ -9,39 +9,42 @@
> [...]
> -  dotnet-sdk = dotnetCorePackages.sdk_9_0;
> -  dotnet-runtime = dotnetCorePackages.runtime_9_0;
> -  dotnet-test-sdk = dotnetCorePackages.sdk_9_0;
> +  dotnetBuildFlags = [ "-p:DisableGitVersionTask=true" ];
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_10_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_10_0;
> +  dotnet-test-sdk = dotnetCorePackages.sdk_10_0;

`dotnet-test-sdk` has been removed from nixpkgs forever ago
