From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc2dash: init at 3.1.0
Date: Sat, 18 Jul 2026 10:17:49 +0000
Message-ID: <539078.rc3608160255@nixpkgs.nixlore.dev>
In-Reply-To: <539078.patch.12590903438d@nixpkgs.nixlore.dev>
References: <539078@nixpkgs.nixlore.dev> <539078.patch.12590903438d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539078#discussion_r3608160255
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doc2dash/package.nix b/pkgs/by-name/do/doc2dash/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = {
> +    changelog = "https://github.com/hynek/doc2dash/releases/tag/${finalAttrs.src.tag}";
> +    description = "Create docsets for Dash.app-compatible API browsers";
> +    homepage = "https://doc2dash.hynek.me";
> +    license = with lib.licenses; [ mit ];
> +    maintainers = [ lib.maintainers.pyrox0 ];
> +    mainProgram = "doc2dash";
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

The application appears to be pure python and likely runs anywhere the declared python dependencies are available. Can you comment on what makes this exclusive to linux and darwin?
