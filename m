From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amaranth-stubs: init at 0.5.0.0
Date: Mon, 29 Jun 2026 20:07:12 +0000
Message-ID: <536766.rc3494415584@nixpkgs.nixlore.dev>
In-Reply-To: <536766.patch.257ec6b737c2@nixpkgs.nixlore.dev>
References: <536766@nixpkgs.nixlore.dev> <536766.patch.257ec6b737c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536766#discussion_r3494415584
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amaranth-stubs/default.nix b/pkgs/development/python-modules/amaranth-stubs/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    setuptools-scm
> +  ];
> +
> +  dependencies = [
> +    amaranth
> +  ];
> +
> +  # doCheck = false;

either remove this or if it's supposed to be there add a comment with some explanation
