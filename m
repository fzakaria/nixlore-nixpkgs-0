From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.suntime: init at 1.4.0, python3Packages.pyopensprinkler: 0.7.19 -> 0.7.22, home-assistant-custom-components.opensprinkler: 1.6.1 -> 2.2.0
Date: Sun, 13 Sep 2026 16:42:07 +0000
Message-ID: <559596.rc4000180444@nixpkgs.nixlore.dev>
In-Reply-To: <559596.rc3997785448@nixpkgs.nixlore.dev>
References: <559596@nixpkgs.nixlore.dev> <559596.rc3997785448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559596#discussion_r4000180444
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/suntime/default.nix b/pkgs/development/python-modules/suntime/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  optional-dependencies = {
> +    dev = [
> +      pytest
> +      ruff
> +    ];
> +  };
> +

Done. Also PTAL at https://github.com/nix-community/nix-init/pull/878
