From: "I-Al-Istannen" <I-Al-Istannen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] securo: init at 0.23.0, nixos/securo: init module, nixos/tests/securo: init tests
Date: Tue, 20 Oct 2026 21:26:32 +0000
Message-ID: <533641.rc4330498956@nixpkgs.nixlore.dev>
In-Reply-To: <533641.patch.1d248674315e@nixpkgs.nixlore.dev>
References: <533641@nixpkgs.nixlore.dev> <533641.patch.1d248674315e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533641#discussion_r4330498956
X-GitHub-Login: I-Al-Istannen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/securo/package.nix b/pkgs/by-name/se/securo/package.nix
> @@ -0,0 +1,176 @@
> [...]
> +    cryptography
> +    fastapi
> +    fastapi-users
> +    fastapi-users-db-sqlalchemy
> +    fastembed
> +    httpx
> +    ofxparse
> +    passlib

And `passlib.optional-dependencies.bcrypt` and the same for a few others according to https://github.com/securo-finance/securo/blob/25132267ae11ebe92a15261010a4069bf5ca7b96/backend/pyproject.toml#L20, I think?
