From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] husky: 8.0.3 -> 9.1.7
Date: Sat, 16 May 2026 14:23:54 +0000
Message-ID: <494397.rc3252929769@nixpkgs.nixlore.dev>
In-Reply-To: <494397.rc3252909875@nixpkgs.nixlore.dev>
References: <494397@nixpkgs.nixlore.dev> <494397.rc3252909875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494397#discussion_r3252929769
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/husky/package.nix b/pkgs/by-name/hu/husky/package.nix
> @@ -2,27 +2,48 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
>  
>    meta = {
>      description = "Git hooks made easy";
>      mainProgram = "husky";
>      homepage = "https://github.com/typicode/husky";
> -    changelog = "https://github.com/typicode/husky/releases/tag/v${version}";
> +    changelog = "https://github.com/typicode/husky/releases/tag/v${finalAttrs.src.tag}";

Youps fixed ^^
