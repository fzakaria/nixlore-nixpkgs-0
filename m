From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 5.3.0-2.25603.1 -> 5.3.0-2.25604.5
Date: Thu, 18 Dec 2025 23:01:42 +0000
Message-ID: <471327.rc2632917884@nixpkgs.nixlore.dev>
In-Reply-To: <471327.rc2632435132@nixpkgs.nixlore.dev>
References: <471327@nixpkgs.nixlore.dev> <471327.rc2632435132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471327#discussion_r2632917884
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
> @@ -6,64 +6,43 @@
> [...]
> -        targetPackages
> -        ;
> -    };
> -  # need sdk on runtime as well
> -  dotnet-runtime = dotnetCorePackages.sdk_10_0;
> +    (combinePackages [
> +      sdk_10_0
> +      sdk_9_0

sorry, no, just forgot to restore that, fixed now
