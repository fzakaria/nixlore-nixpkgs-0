From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tcia-utils: init at 3.2.1
Date: Sun, 15 Mar 2026 12:20:23 +0000
Message-ID: <491065.rc2936670302@nixpkgs.nixlore.dev>
In-Reply-To: <491065.patch.9727939258f4@nixpkgs.nixlore.dev>
References: <491065@nixpkgs.nixlore.dev> <491065.patch.9727939258f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491065#discussion_r2936670302
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tcia-utils/default.nix b/pkgs/development/python-modules/tcia-utils/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pandas,
> +  plotly,
> +  requests,
> +  tqdm,
> +  unidecode,
> +  hatchling,
> +}:
> +buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs: {
```
Pls use finalAttrs. See: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370
