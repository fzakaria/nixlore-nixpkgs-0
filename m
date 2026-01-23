From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reevr: init at 1.4.0
Date: Fri, 23 Jan 2026 12:27:23 +0000
Message-ID: <482839.rc2721003844@nixpkgs.nixlore.dev>
In-Reply-To: <482839.rc2720925328@nixpkgs.nixlore.dev>
References: <482839@nixpkgs.nixlore.dev> <482839.rc2720925328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482839#discussion_r2721003844
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reevr/package.nix b/pkgs/by-name/re/reevr/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  meta = {
> +    description = "Convolution reverb with pre and post modulation";
> +    homepage = "https://github.com/tiagolr/reevr";
> +    changelog = "https://github.com/tiagolr/reevr/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ magnetophon ];
> +    mainProgram = "REEV-R";

Ah, yes, good catch.
