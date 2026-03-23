From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Mon, 23 Mar 2026 19:15:01 +0000
Message-ID: <502031.rc2977058665@nixpkgs.nixlore.dev>
In-Reply-To: <502031.rc2976976857@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.rc2976976857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r2977058665
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometrix/default.nix b/pkgs/development/python-modules/prometrix/default.nix
> @@ -3,53 +3,53 @@
> [...]
>      botocore
> -    dateparser
> -    matplotlib
> -    numpy
> -    pandas
>      prometheus-api-client
> -    pydantic
> +    pydantic_1

I tried switching `pydantic_1` -> `pydantic` but krr fails at import. Ot uses `pydantic.BaseSettings`, which moved to `pydantic-settings` in v2. Upstream still pins `pydantic ^1.10.7`. What would you recommend?
