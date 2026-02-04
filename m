From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update references to `nixfmt-rfc-style` to `treefmt`
Date: Wed, 04 Feb 2026 21:33:24 +0000
Message-ID: <486664.rc2766068374@nixpkgs.nixlore.dev>
In-Reply-To: <486664.rc2763584150@nixpkgs.nixlore.dev>
References: <486664@nixpkgs.nixlore.dev> <486664.rc2763584150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486664#discussion_r2766068374
X-GitHub-Login: MattSturgeon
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

> Would be nice to recommend a treefmt vscode extension here as well

Does that work well with a treefmt configured by a devshell (which may not be active)? Or does it assume there is a `treefmt.toml` file in the repo and a `treefmt` exe on the system PATH?
