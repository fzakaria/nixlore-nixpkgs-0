From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Wed, 02 Sep 2026 18:40:33 +0000
Message-ID: <558890.rc3917456814@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#discussion_r3917456814
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript/package.nix b/pkgs/by-name/ty/typescript/package.nix
> @@ -1,48 +1,94 @@
> [...]
> +    ];
>    };
>  
>    meta = {
> -    description = "Superset of JavaScript that compiles to clean JavaScript output";
> -    homepage = "https://www.typescriptlang.org/";
> -    changelog = "https://github.com/microsoft/TypeScript/releases/tag/v${finalAttrs.version}";
> +    description = "Go implementation of TypeScript";

For this PR's purpose, I think this description should be updated to drop `Go implementation`.
