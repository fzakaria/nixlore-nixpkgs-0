From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.prometrix: 0.1.18-unstable-2024-04-30 -> 0.2.9-unstable-2026-03-01; krr: 1.7.1 -> 1.28.0
Date: Mon, 25 May 2026 22:05:46 +0000
Message-ID: <498992.rc3300110420@nixpkgs.nixlore.dev>
In-Reply-To: <498992.patch.57df6b7284a3@nixpkgs.nixlore.dev>
References: <498992@nixpkgs.nixlore.dev> <498992.patch.57df6b7284a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498992#discussion_r3300110420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
> @@ -8,45 +8,56 @@
> [...]
> +    "prometheus-api-client"
> +    "pydantic"
> +    "pyyaml"
> +    "setuptools"
> +    "tenacity"
> +    "typing-extensions"
> +    "typer"
> +  ];

```suggestion
  pythonRelaxDeps = true;
```
