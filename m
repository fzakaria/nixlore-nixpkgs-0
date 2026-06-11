From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bittensor: init at 10.5.0
Date: Thu, 11 Jun 2026 18:20:21 +0000
Message-ID: <517497.rc3398175592@nixpkgs.nixlore.dev>
In-Reply-To: <517497.rc3384988859@nixpkgs.nixlore.dev>
References: <517497@nixpkgs.nixlore.dev> <517497.rc3384988859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517497#discussion_r3398175592
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bittensor/default.nix b/pkgs/development/python-modules/bittensor/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    packaging
> +    pycryptodome
> +    pydantic
> +    python-statemachine
> +    pyyaml
> +    requests
> +    retry
> +    setuptools

PRs are merged; ~~dropping the dep is safe for the current version, and will match the next versions pyproject directly as well.~~

Upstream bumped versions on all packages, so the relevant PRs are now included
