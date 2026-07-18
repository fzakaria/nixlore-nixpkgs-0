From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc2dash: init at 3.1.0
Date: Sat, 18 Jul 2026 17:11:36 +0000
Message-ID: <539078.rc3608808696@nixpkgs.nixlore.dev>
In-Reply-To: <539078.rc3608160255@nixpkgs.nixlore.dev>
References: <539078@nixpkgs.nixlore.dev> <539078.rc3608160255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539078#discussion_r3608808696
X-GitHub-Login: pyrox0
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

Wasn't sure if `buildPythonApplication` sets platforms by default, so I just put those since it's a combination i use regularly. if it does set a default im glad to remove it.
