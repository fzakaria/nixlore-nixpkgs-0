From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sat, 02 May 2026 03:07:09 +0000
Message-ID: <482821.rc3175995948@nixpkgs.nixlore.dev>
In-Reply-To: <482821.patch.ad71265d353c@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.patch.ad71265d353c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3175995948
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/README.md b/pkgs/applications/editors/vscode/extensions/README.md
> @@ -2,10 +2,13 @@
> [...]
> +* Extensions are named in the **lowercase** version of the extension's unique identifier which is found on the extension's
> +  marketplace page, and is the name under which the extension is installed by VSCode under `~/.vscode`.
>    Extension location should be: ${lib.strings.toLower mktplcRef.publisher}.${lib.string.toLower mktplcRef.name}
>  
> -* When adding a new extension, place its definition in a `default.nix` file in a directory with the extension's ID (e.g. `publisher.extension-name/default.nix`) and refer to it in `./default.nix`, e.g. `publisher.extension-name = callPackage ./publisher.extension-name { };`.
> +* When adding a new extension, place its definition in a `default.nix` file in a directory with the extension's ID
> +  (e.g. `publisher.extension-name/default.nix`) and refer to it in `./default.nix`,
> +  e.g. `publisher.extension-name = callPackage ./publisher.extension-name { };`.

Same
```suggestion
* When adding a new extension, place its definition in a `default.nix` file in a directory with the extension's ID (e.g. `publisher.extension-name/default.nix`) and refer to it in `./default.nix`,ce.g. `publisher.extension-name = callPackage ./publisher.extension-name { };`.
```
