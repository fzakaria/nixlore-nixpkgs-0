From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extism-js: build from source
Date: Mon, 20 Apr 2026 13:58:25 +0000
Message-ID: <500048.rc3111194213@nixpkgs.nixlore.dev>
In-Reply-To: <500048.patch.cc5d4e9bc30c@nixpkgs.nixlore.dev>
References: <500048@nixpkgs.nixlore.dev> <500048.patch.cc5d4e9bc30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500048#discussion_r3111194213
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extism-js-core/package.nix b/pkgs/by-name/ex/extism-js-core/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  version = "1.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "extism";
> +    repo = "js-pdk";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-CLyH0gDtw988cTcw4B86/kejfbYWMXEVG9Y6PKAZazE=";
> +  };

I don't really like that this is a separate package in by-name, especially taking a duplicate src, but I'm not sure how to handle the fact that this is referenced through `pkgsCross`. Suggestions welcome
