From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crossmacro: 1.3.1 -> 1.5.0
Date: Fri, 30 Oct 2026 20:03:11 +0000
Message-ID: <565380.rc4427978746@nixpkgs.nixlore.dev>
In-Reply-To: <565380.rc4349300298@nixpkgs.nixlore.dev>
References: <565380@nixpkgs.nixlore.dev> <565380.rc4349300298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565380#discussion_r4427978746
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossmacro/package.nix b/pkgs/by-name/cr/crossmacro/package.nix
> @@ -83,60 +59,134 @@ buildDotnetModule rec {
> [...]
> +  };
> 
>    meta = {
> -    description = "Cross-platform mouse and keyboard macro recorder and player";
> +    description = "Mouse and keyboard macro recorder and automation tool";
>      homepage = "https://github.com/alper-han/CrossMacro";
> -    changelog = "https://github.com/alper-han/CrossMacro/releases/tag/v${version}";
> +    changelog = "https://github.com/alper-han/CrossMacro/releases/tag/v${finalAttrs.version}";

Thanks for the suggestion
