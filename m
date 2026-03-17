From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiwix-apple: init at 3.13.0
Date: Tue, 17 Mar 2026 22:24:52 +0000
Message-ID: <500784.rc2949858041@nixpkgs.nixlore.dev>
In-Reply-To: <500784.patch.dc943556f246@nixpkgs.nixlore.dev>
References: <500784@nixpkgs.nixlore.dev> <500784.patch.dc943556f246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500784#discussion_r2949858041
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiwix-apple/package.nix b/pkgs/by-name/ki/kiwix-apple/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://download.kiwix.org/release/kiwix-macos/kiwix-macos_${finalAttrs.version}.dmg";
> +    hash = "sha256-f9Un5ufiwwDiMesdw2dtnHWLM4ZtGMnFcGMuR3aIvHs=";
> +  };
> +
> +  sourceRoot = ".";
> +

```suggestion

  strictDeps = true;

```
