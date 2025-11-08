From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.streamingjson: init at 0.0.5
Date: Sat, 08 Nov 2025 17:31:05 +0000
Message-ID: <459699.rc2507034053@nixpkgs.nixlore.dev>
In-Reply-To: <459699.patch.efabfaf55b30@nixpkgs.nixlore.dev>
References: <459699@nixpkgs.nixlore.dev> <459699.patch.efabfaf55b30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459699#discussion_r2507034053
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streamingjson/default.nix b/pkgs/development/python-modules/streamingjson/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-k7AofOStQIkwj75XRbi/1js55EWm84kUdOqEkShKI+M=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ ];
> +
> +  doCheck = false;

must specify why:

> If checks are partially or fully disabled, document why.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages (sadly not in a very convenient place of the docs)
