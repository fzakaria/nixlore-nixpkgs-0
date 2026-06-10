From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.labgrid: 25.0.1 -> 26.0
Date: Wed, 10 Jun 2026 13:33:22 +0000
Message-ID: <530356.rc3388721355@nixpkgs.nixlore.dev>
In-Reply-To: <530356.rc3388663744@nixpkgs.nixlore.dev>
References: <530356@nixpkgs.nixlore.dev> <530356.rc3388663744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530356#discussion_r3388721355
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
> @@ -26,39 +28,28 @@
> [...]
> -      url = "https://github.com/Emantor/labgrid/commit/f0b672afe1e8976c257f0adff9bf6e7ee9760d6f.patch";
> -      sha256 = "sha256-M7rg+W9SjWDdViWyWe3ERzbUowxzf09c4w1yG3jQGak=";
> -    })
> -    # Fix test_help under python 3.14 argparse colored output.
> -    (fetchpatch2 {
> -      url = "https://github.com/labgrid-project/labgrid/commit/417ace60b9dc043767afb312113a02bcb0807b17.patch?full_index=1";
> -      hash = "sha256-QCkO/PQbosqUldzJiOyF6BHvyzZI06CGs9IxHPPa6Ek=";
> +      url = "https://github.com/Emantor/labgrid/commit/cc340aab863acb85faa6067dbeac7c84742aa2d8.patch";

Right, I'll still want this to be fixed for the tests upstream, but if we can test with it in nixpkgs we should.
