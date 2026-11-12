From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Thu, 12 Nov 2026 14:26:05 +0000
Message-ID: <586824.rc4551710743@nixpkgs.nixlore.dev>
In-Reply-To: <586824.patch.a44c22be3d86@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev> <586824.patch.a44c22be3d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4551710743
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalab-capsule/default.nix b/pkgs/development/python-modules/datalab-capsule/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +      fastapi
> +      uvicorn
> +    ];
> +    test = [
> +      h5py
> +      httpx
> +      numpy
> +    ];

I am not sure what's the best way to explain this, but Python ecosystem leaders usually require here to remove this attribute, and simply list the test dependencies in `nativeCheckInputs`.
