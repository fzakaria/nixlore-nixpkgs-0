From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Tue, 16 Sep 2025 21:02:36 +0000
Message-ID: <442841.rc2353647949@nixpkgs.nixlore.dev>
In-Reply-To: <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2353647949
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thumbor/package.nix b/pkgs/by-name/th/thumbor/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    sentry-sdk
> +    redis
> +  ];
> +
> +  preCheck = ''
> +    # Cleaning up the thumbor directory is necessary to avoid errors with
> +    # Python extension modules
> +    ${findutils}/bin/find thumbor -type f -name '*.py' -delete

```suggestion
    find thumbor -type f -name '*.py' -delete
```
that should already be there and if not go to nativeBuildInputs
