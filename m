From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Thu, 08 Oct 2026 04:25:44 +0000
Message-ID: <564353.rc4214639423@nixpkgs.nixlore.dev>
In-Reply-To: <564353.patch.66cfabc46d23@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev> <564353.patch.66cfabc46d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#discussion_r4214639423
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpx2-pytest/default.nix b/pkgs/development/python-modules/httpx2-pytest/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "pytest_httpx2"
> +  ];
> +
> +  meta = {
> +    description = "pytest-httpx fork for httpx2";

```suggestion
    description = "Pytest-httpx fork for httpx2";
```
