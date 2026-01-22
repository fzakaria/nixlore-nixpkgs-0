From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.syntax-highlighting: init at version 2.0.2
Date: Thu, 22 Jan 2026 17:48:16 +0000
Message-ID: <477596.rc2717973924@nixpkgs.nixlore.dev>
In-Reply-To: <477596.patch.428c05fee683@nixpkgs.nixlore.dev>
References: <477596@nixpkgs.nixlore.dev> <477596.patch.428c05fee683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477596#discussion_r2717973924
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/syntax-highlighting-ng/default.nix b/pkgs/by-name/an/anki/addons/syntax-highlighting-ng/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = ''
> +      Allows you to insert syntax-highlighted code snippets in Anki flashcards.
> +    '';
> +    homepage = "https://github.com/cav71/syntax-highlighting-ng";
> +    license = lib.licenses.agpl3Plus;

I couldn't find any indication that this add-on supports agpl versions greater than 3.
