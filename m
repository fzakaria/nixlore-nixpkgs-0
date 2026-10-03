From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sat, 03 Oct 2026 18:31:30 +0000
Message-ID: <524420.rc4174333138@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.d7431098cac2@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.d7431098cac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4174333138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pelican-panel/package.nix b/pkgs/by-name/pe/pelican-panel/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +      pname
> +      src
> +      version
> +      ;
> +    composerNoDev = true;
> +    composerNoPlugins = true;
> +    composerNoScripts = true;
> +    composerStrictValidation = true;

Are those no the default? Please do not repeat the default flags here.
