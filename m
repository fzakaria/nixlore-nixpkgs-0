From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dashscope: 1.25.9 -> 1.26.6
Date: Mon, 10 Aug 2026 17:37:03 +0000
Message-ID: <550380.rc3751893288@nixpkgs.nixlore.dev>
In-Reply-To: <550380.patch.012818e23cc8@nixpkgs.nixlore.dev>
References: <550380@nixpkgs.nixlore.dev> <550380.patch.012818e23cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550380#discussion_r3751893288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dashscope/default.nix b/pkgs/development/python-modules/dashscope/default.nix
> @@ -46,6 +67,10 @@ buildPythonPackage rec {
> [...]
>    nativeCheckInputs = [
>      pytestCheckHook
> +    pytest-asyncio
> +    pydantic
> +    tenacity
> +    # Optional dependencies
>      tiktoken
>    ];

```suggestion
    tenacity
  ]
  ++ optional-dependencies.tiktoken;
```
