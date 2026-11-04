From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ouilookup: init at 0.3.1
Date: Wed, 04 Nov 2026 14:06:40 +0000
Message-ID: <582906.rc4468523042@nixpkgs.nixlore.dev>
In-Reply-To: <582906.patch.d89704f91efc@nixpkgs.nixlore.dev>
References: <582906@nixpkgs.nixlore.dev> <582906.patch.d89704f91efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582906#discussion_r4468523042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ouilookup/default.nix b/pkgs/development/python-modules/ouilookup/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchPypi {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-gVAQkGvDSqFTuKx8dqqoMTSaN9Wr0Vg3vECOac1fF2Y=";
> +  };
> +
> +  build-system = [ poetry-core ];
> +
> +  pythonImportsCheck = [ "ouilookup" ];

https://github.com/ndejong/ouilookup/tree/main/tests
