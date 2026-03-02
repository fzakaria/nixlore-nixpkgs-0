From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Mon, 02 Mar 2026 18:53:07 +0000
Message-ID: <493089.rc2874107480@nixpkgs.nixlore.dev>
In-Reply-To: <493089.patch.81de696839d7@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.patch.81de696839d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r2874107480
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modal/default.nix b/pkgs/development/python-modules/modal/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +  synchronicity,
> +  toml,
> +  typer,
> +  types-toml,
> +  watchfiles,
> +}:
> +
> +buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs: {
```
See : https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370
