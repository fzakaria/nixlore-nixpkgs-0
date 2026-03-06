From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: expose makeMuslParsedPlatform
Date: Fri, 06 Mar 2026 22:39:42 +0000
Message-ID: <490520.rc2898207359@nixpkgs.nixlore.dev>
In-Reply-To: <490520.rc2898183853@nixpkgs.nixlore.dev>
References: <490520@nixpkgs.nixlore.dev> <490520.rc2898183853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490520#discussion_r2898207359
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -974,6 +974,41 @@ rec {
>      in
>      "${cpuName}-${vendor.name}-${kernelName kernel}${optExecFormat}${optAbi}";
>  
> +  # This is a function from parsed platforms (like stdenv.hostPlatform.parsed)
> +  # to parsed platforms.
> +  makeMuslParsedPlatform =

https://github.com/NixOS/nixpkgs/pull/497385
