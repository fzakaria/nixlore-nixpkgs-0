From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxvdmtool: init at 0-unstable-2026-01-26
Date: Thu, 21 May 2026 01:24:25 +0000
Message-ID: <457079.rc3278080072@nixpkgs.nixlore.dev>
In-Reply-To: <457079.patch.bb72df39df62@nixpkgs.nixlore.dev>
References: <457079@nixpkgs.nixlore.dev> <457079.patch.bb72df39df62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457079#discussion_r3278080072
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxvdmtool/package.nix b/pkgs/by-name/tu/tuxvdmtool/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "tuxvdmtool";
> +    rev = "9a23e6260db4f721ffcebba13b604c1fbeb9191b";
> +    hash = "sha256-Jo0lz3AEnaIKEpHSCTxQK/0jRdJR/a453PGXPAUJDXs=";
> +  };
> +
> +  cargoHash = "sha256-bnBtchG87ya7nlf20Zv3htnZDN5jv29DKY+8nx5CK5o=";
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
```
