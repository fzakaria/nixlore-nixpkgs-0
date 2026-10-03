From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sat, 03 Oct 2026 18:31:16 +0000
Message-ID: <524420.rc4174332301@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.d7431098cac2@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.d7431098cac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4174332301
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pelican-panel/package.nix b/pkgs/by-name/pe/pelican-panel/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "pelican";
> +    repo = "panel";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-fjY2nHYpSMKBGn+VHb5hsuKcerSy/efp0WenL5yIStQ=";
> +  };
> +

```suggestion

  strictDeps = true;
  __structuredAttrs = true;

```
