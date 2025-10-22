From: "erooke" <erooke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.marimo: 0.15.2 -> 0.19.5
Date: Wed, 22 Oct 2025 14:46:16 +0000
Message-ID: <443053.rc2452365958@nixpkgs.nixlore.dev>
In-Reply-To: <443053.r3366167454@nixpkgs.nixlore.dev>
References: <443053@nixpkgs.nixlore.dev> <443053.r3366167454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443053#discussion_r2452365958
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
> @@ -31,15 +35,27 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "marimo-team";
> +      repo = "msgspec";
> +      rev = "0.19.2";
> +      hash = "sha256-rZv/6xZsE6NNbQnTXq5HKsAHm3yHpzlrgNOP2v8s0KI=";
> +    };
> +    build-system = [ setuptools versioneer ];
> +  });

```suggestion
    build-system = [
      setuptools
      versioneer
     ];
  });
```

per the [ci error](https://github.com/NixOS/nixpkgs/actions/runs/18607441030/job/53059510998?pr=443053)
