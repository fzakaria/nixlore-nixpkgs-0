From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cleanit: fix build
Date: Mon, 13 Jul 2026 13:24:24 +0000
Message-ID: <541428.rc3570979716@nixpkgs.nixlore.dev>
In-Reply-To: <541428.patch.a823d0d8ac59@nixpkgs.nixlore.dev>
References: <541428@nixpkgs.nixlore.dev> <541428.patch.a823d0d8ac59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541428#discussion_r3570979716
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cleanit/default.nix b/pkgs/development/python-modules/cleanit/default.nix
> @@ -44,6 +44,7 @@ buildPythonPackage rec {
>    ];
>  
>    pythonRelaxDeps = [
> +    "chardet"
>      "click"
>      "jsonschema"

These can be dropped

```suggestion
```
