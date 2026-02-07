From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update references to `nixfmt-rfc-style` to `treefmt`
Date: Sat, 07 Feb 2026 21:57:55 +0000
Message-ID: <486664.rc2778129834@nixpkgs.nixlore.dev>
In-Reply-To: <486664.rc2763584150@nixpkgs.nixlore.dev>
References: <486664@nixpkgs.nixlore.dev> <486664.rc2763584150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486664#discussion_r2778129834
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/README.md b/pkgs/applications/editors/vscode/extensions/README.md
> @@ -7,7 +7,7 @@
>  
>  * When adding a new extension, place its definition in a `default.nix` file in a directory with the extension's ID (e.g. `publisher.extension-name/default.nix`) and refer to it in `./default.nix`, e.g. `publisher.extension-name = callPackage ./publisher.extension-name { };`.
>  
> -* Currently `nixfmt-rfc-style` formatter is being used to format the VSCode extensions.
> +* Use `nix-shell --run treefmt` to format the VSCode extensions.

Yeah, we need better IDE integration. This is on my long-term wishlist: https://github.com/numtide/treefmt/issues/583
