From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: update all plugins
Date: Tue, 21 Oct 2025 11:35:55 +0000
Message-ID: <453928.rc2447817273@nixpkgs.nixlore.dev>
In-Reply-To: <453928.rc2447408260@nixpkgs.nixlore.dev>
References: <453928@nixpkgs.nixlore.dev> <453928.rc2447408260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453928#discussion_r2447817273
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/update-plugins.py b/pkgs/by-name/dp/dprint/plugins/update-plugins.py
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i python -p nix 'python3.withPackages (pp: [ pp.requests ])'
> +#!nix-shell -i python -p nix nixfmt-rfc-style 'python3.withPackages (pp: [ pp.requests ])'

changed to nixfmt, and also added pure flag.
