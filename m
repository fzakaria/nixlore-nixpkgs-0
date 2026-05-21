From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.msgpack-numpy-opentensor: init at 0.5.0
Date: Thu, 21 May 2026 00:16:01 +0000
Message-ID: <516293.rc3277888308@nixpkgs.nixlore.dev>
In-Reply-To: <516293.rc3277794392@nixpkgs.nixlore.dev>
References: <516293@nixpkgs.nixlore.dev> <516293.rc3277794392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516293#discussion_r3277888308
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msgpack-numpy-opentensor/default.nix b/pkgs/development/python-modules/msgpack-numpy-opentensor/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-ITIywg4u/VKOyKmIK2Beith8/DW1ffz+/gXTOqqr5XQ=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    msgpack
> +    numpy
> +  ];
> +

I always forget about the tests ^^', added
