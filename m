From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.2
Date: Wed, 18 Feb 2026 08:35:48 +0000
Message-ID: <485482.rc2821023545@nixpkgs.nixlore.dev>
In-Reply-To: <485482.patch.b7f4508f53a8@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev> <485482.patch.b7f4508f53a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482#discussion_r2821023545
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inventree/default.nix b/pkgs/development/python-modules/inventree/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    invoke
> +    coverage
> +    coveralls
> +    pillow
> +  ];
> +
> +  # Tests require running inventree server
> +  pytestImportsCheck = [ "inventree" ];

```suggestion
  # Tests require running inventree server
  doCheck = false;
  
  pytestImportsCheck = [ "inventree" ];
```
