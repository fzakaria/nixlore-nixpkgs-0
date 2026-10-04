From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Sun, 04 Oct 2026 20:03:44 +0000
Message-ID: <564353.rc4179114393@nixpkgs.nixlore.dev>
In-Reply-To: <564353.rc4116180827@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev> <564353.rc4116180827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#discussion_r4179114393
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpx2-pytest/default.nix b/pkgs/development/python-modules/httpx2-pytest/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    httpx2
> +    pytest
> +  ];
> +
> +  pythonImportsCheck = [
> +    "pytest_httpx2"
> +  ];
> +

Done. Thank you for spotting this!
