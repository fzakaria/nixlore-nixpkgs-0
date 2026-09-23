From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Wed, 23 Sep 2026 12:42:22 +0000
Message-ID: <564353.rc4082520412@nixpkgs.nixlore.dev>
In-Reply-To: <564353.patch.66cfabc46d23@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev> <564353.patch.66cfabc46d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#discussion_r4082520412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpx2-pytest/default.nix b/pkgs/development/python-modules/httpx2-pytest/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    httpx2
> +    pytest
> +  ];
> +
> +  optional-dependencies = {
> +    testing = [
> +      pytest-asyncio
> +      pytest-cov

I would omit testing, as we would use pytest-cov-stub anyhow.
