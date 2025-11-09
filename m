From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyhanko: 0.25.3 -> 0.31.0
Date: Sun, 09 Nov 2025 23:54:15 +0000
Message-ID: <459577.rc2508410587@nixpkgs.nixlore.dev>
In-Reply-To: <459577.patch.9ae26d377806@nixpkgs.nixlore.dev>
References: <459577@nixpkgs.nixlore.dev> <459577.patch.9ae26d377806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459577#discussion_r2508410587
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyhanko/default.nix b/pkgs/development/python-modules/pyhanko/default.nix
> @@ -90,16 +98,18 @@ buildPythonPackage rec {
>      pytestCheckHook
>      python-pae
>      requests-mock
> +    pyhanko.testData

```suggestion
    passthru.testData
```
