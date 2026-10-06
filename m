From: "oskardotglobal" <oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Tue, 06 Oct 2026 11:56:22 +0000
Message-ID: <524420.rc4194930218@nixpkgs.nixlore.dev>
In-Reply-To: <524420.rc4174330959@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.rc4174330959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4194930218
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pelican-panel/package.nix b/pkgs/by-name/pe/pelican-panel/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    };
> +
> +    tests = {
> +      inherit (nixosTests) pelican-panel;
> +    };
> +  };
> +
> +  strictDeps = true;

This contradicts your first comment, should it be meta and nothing or meta always last?
