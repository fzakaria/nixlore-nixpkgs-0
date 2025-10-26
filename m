From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.dedupe: init at 3.0.3
Date: Sun, 26 Oct 2025 23:24:02 +0000
Message-ID: <453792.rc2464162639@nixpkgs.nixlore.dev>
In-Reply-To: <453792.rc2463163630@nixpkgs.nixlore.dev>
References: <453792@nixpkgs.nixlore.dev> <453792.rc2463163630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453792#discussion_r2464162639
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dedupe/default.nix b/pkgs/development/python-modules/dedupe/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +      hash = "sha256-tfBJeaeZw5w5OwM+AOfy9H6P2zbShjN/kuzEbpxATHI=";
> +    };
> +
> +    postPatch = ''
> +      # Remove coverage flags from pytest configuration
> +      substituteInPlace pyproject.toml \
> +        --replace-fail 'addopts = "--cov dedupe --cov-report xml"' 'addopts = ""'
> +    '';

Done
