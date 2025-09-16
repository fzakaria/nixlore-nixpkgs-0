From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Tue, 16 Sep 2025 21:03:22 +0000
Message-ID: <442841.rc2353649280@nixpkgs.nixlore.dev>
In-Reply-To: <442841.patch.a1a7f6ed6ed8@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.patch.a1a7f6ed6ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2353649280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jpegiptc/default.nix b/pkgs/development/python-modules/jpegiptc/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-5yWDDF0JFGY3JxvvyHj7bLGjwo/tJM2ZqN0AmSQdZjs=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel
> +  ];
> +

```suggestion

  # tests do not use pytest but some self written scripts
  doCheck = false;

```
