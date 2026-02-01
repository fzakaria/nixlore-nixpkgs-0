From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] vikunja, vikunja-desktop: 0.24.6 -> 1.0.0
Date: Sun, 01 Feb 2026 10:51:33 +0000
Message-ID: <485860.rc2751054476@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860#discussion_r2751054476
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
> @@ -49,7 +49,7 @@ let
>        pnpm_9
>      ];
>  
> -    doCheck = true;
> +    doCheck = !stdenv.hostPlatform.isDarwin;
>  
>      postBuild = ''

sass-embedded also needs patching: https://github.com/go-vikunja/vikunja/issues/347#issuecomment-2466789657
