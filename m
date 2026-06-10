From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bittensor: init at 10.5.0
Date: Wed, 10 Jun 2026 16:40:07 +0000
Message-ID: <517497.rc3389953269@nixpkgs.nixlore.dev>
In-Reply-To: <517497.rc3384988859@nixpkgs.nixlore.dev>
References: <517497@nixpkgs.nixlore.dev> <517497.rc3384988859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517497#discussion_r3389953269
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

I added it because it's explicitly specified in their [`pyproject`s dependencies](https://github.com/latent-to/bittensor/blob/8725cd4c488ae1cc041f4fedc1b04fcaf188f849/pyproject.toml#L17) (not just `build-system`). Why? I have no idea ^^'

 It seems to work without it being explicitly in the dependencies as well.
Keeping it matches upstream more closely, so I'm leaning towards that, but if you want I can remove it
