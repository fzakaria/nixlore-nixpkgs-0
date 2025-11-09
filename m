From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svg-term: init at 2.1.1
Date: Sun, 09 Nov 2025 13:40:51 +0000
Message-ID: <452079.rc2508039941@nixpkgs.nixlore.dev>
In-Reply-To: <452079.rc2507347926@nixpkgs.nixlore.dev>
References: <452079@nixpkgs.nixlore.dev> <452079.rc2507347926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452079#discussion_r2508039941
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svg-term/package.nix b/pkgs/by-name/sv/svg-term/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = {
> +    description = "Share terminal sessions as razor-sharp animated SVG everywhere";
> +    homepage = "https://github.com/marionebl/svg-term-cli";
> +    license = lib.licenses.mit;
> +    mainProgram = "svg-term";
> +    maintainers = with lib.maintainers; [ samestep ];
> +    platforms = lib.platforms.all;

Removed, thanks!
