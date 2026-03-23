From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.prometrix: 0.1.18-unstable-2024-04-30 -> 0.2.9-unstable-2026-03-01; krr: 1.7.1 -> 1.28.0
Date: Mon, 23 Mar 2026 09:54:14 +0000
Message-ID: <498992.rc2973968836@nixpkgs.nixlore.dev>
In-Reply-To: <498992.patch.57df6b7284a3@nixpkgs.nixlore.dev>
References: <498992@nixpkgs.nixlore.dev> <498992.patch.57df6b7284a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498992#discussion_r2973968836
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
> @@ -6,47 +6,59 @@
> [...]
> +      --replace-fail 'prometheus-api-client = "0.5.3"' 'prometheus-api-client = "*"' \
> +      --replace-fail 'pydantic = "^1.10.7"' 'pydantic = "*"' \
> +      --replace-fail 'pyyaml = "6.0.1"' 'pyyaml = "*"' \
> +      --replace-fail 'setuptools = "^80.9.0"' 'setuptools = "*"' \
> +      --replace-fail 'tenacity = "^9.0.0"' 'tenacity = "*"' \
> +      --replace-fail 'typing-extensions = "4.6.0"' 'typing-extensions = "*"' \
> +      --replace-fail 'typer = { extras = ["all"], version = "^0.7.0" }' 'typer = { extras =  ["all"], version = "*" }'
>    '';

Perhaps it's better to use [`pythonRelaxDeps`](https://github.com/NixOS/nixpkgs/blob/2ba00ee5d9a247d97efe645ace915549b70c2f15/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook).
