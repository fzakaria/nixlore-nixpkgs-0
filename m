From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hue: init at 1.0.0
Date: Thu, 08 Jan 2026 20:44:57 +0000
Message-ID: <427730.rc2673840738@nixpkgs.nixlore.dev>
In-Reply-To: <427730.patch.6db58be14539@nixpkgs.nixlore.dev>
References: <427730@nixpkgs.nixlore.dev> <427730.patch.6db58be14539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427730#discussion_r2673840738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hue/package.nix b/pkgs/by-name/hu/hue/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  patches = [
> +    # These patches are required because the old versions of these dependencies do not
> +    # play nicely on NixOS - so they were updated. Unfortunately, these updates also came with
> +    # API updates, so I had to patch those too myself.
> +    ./cargo-toml.patch
> +    ./xtask-cargo-toml.patch
> +    ./src-editor.patch
> +    ./src-gui-analyzer.patch

Can we overhelp the patches them upstream?
