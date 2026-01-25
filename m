From: "dastarruer" <dastarruer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.syntax-highlighting: init at version 2.0.2
Date: Sun, 25 Jan 2026 16:05:42 +0000
Message-ID: <477596.rc2725661724@nixpkgs.nixlore.dev>
In-Reply-To: <477596.rc2717973924@nixpkgs.nixlore.dev>
References: <477596@nixpkgs.nixlore.dev> <477596.rc2717973924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477596#discussion_r2725661724
X-GitHub-Login: dastarruer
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

I've just changed the license to `agpl3Only`.
