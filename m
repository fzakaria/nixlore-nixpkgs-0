From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onscripter: init at 20230825
Date: Wed, 15 Oct 2025 19:23:15 +0000
Message-ID: <451514.rc2433698955@nixpkgs.nixlore.dev>
In-Reply-To: <451514.patch.c49d51b8232e@nixpkgs.nixlore.dev>
References: <451514@nixpkgs.nixlore.dev> <451514.patch.c49d51b8232e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451514#discussion_r2433698955
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onscripter/package.nix b/pkgs/by-name/on/onscripter/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  version = "20230825";
> +
> +  src = fetchFromGitHub {
> +    owner = "ogapee";
> +    repo = "onscripter";
> +    rev = finalAttrs.version;
> +    hash = "sha256-XaZTtOkV+2dHmcgZ4GbyiMxRBYdwT5eHxx+r05eAmBw=";
> +  };

Is this the official upstream? It seems like maintenance may be abandoned?
