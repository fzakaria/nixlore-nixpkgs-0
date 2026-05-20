From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.msgpack-numpy-opentensor: init at 0.5.0
Date: Wed, 20 May 2026 23:42:42 +0000
Message-ID: <516293.rc3277793570@nixpkgs.nixlore.dev>
In-Reply-To: <516293.patch.0da76b186587@nixpkgs.nixlore.dev>
References: <516293@nixpkgs.nixlore.dev> <516293.patch.0da76b186587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516293#discussion_r3277793570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msgpack-numpy-opentensor/default.nix b/pkgs/development/python-modules/msgpack-numpy-opentensor/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    numpy
> +  ];
> +
> +  pythonImportsCheck = [ "msgpack_numpy" ];
> +
> +  meta = {
> +    description = "Numpy data serialization using msgpack (opentensor fork)";
> +    homepage = "https://pypi.org/project/msgpack-numpy-opentensor";

```suggestion
    homepage = "https://github.com/opentensor/msgpack-numpy";
```
