From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lojack-api: init at 0.7.2
Date: Mon, 06 Apr 2026 00:21:35 +0000
Message-ID: <506813.rc3037539762@nixpkgs.nixlore.dev>
In-Reply-To: <506813.patch.50975bda6c5d@nixpkgs.nixlore.dev>
References: <506813@nixpkgs.nixlore.dev> <506813.patch.50975bda6c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506813#discussion_r3037539762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lojack-api/default.nix b/pkgs/development/python-modules/lojack-api/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    pytestCheckHook
> +    pytest-asyncio
> +  ];
> +
> +  pythonImportsCheck = [ "lojack_api" ];
> +
> +  meta = {
> +    description = "An async Python client library for the Spireon LoJack API";

```suggestion
    description = "Async Python client library for the Spireon LoJack API";
```
