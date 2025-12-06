From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bugwarrior: 1.8.0 -> 2.0.0
Date: Sat, 06 Dec 2025 19:19:10 +0000
Message-ID: <465130.rc2595314995@nixpkgs.nixlore.dev>
In-Reply-To: <465130.patch.ad6e7926d1ca@nixpkgs.nixlore.dev>
References: <465130@nixpkgs.nixlore.dev> <465130.patch.ad6e7926d1ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465130#discussion_r2595314995
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bugwarrior/default.nix b/pkgs/development/python-modules/bugwarrior/default.nix
> @@ -4,65 +4,64 @@
> [...]
> +  version = "2.0.0";
> +  disabled = pythonOlder "3.10";
> +  pyproject = true;
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "f024c29d2089b826f05481cace33a62aa984f33e98d226f6e41897e6f11b3f51";
> +    sha256 = "sha256-blTKtNfhTZyJHwIOq1P7HjtEmNnz/bL6dWr402veNm4=";

```suggestion
    hash = "sha256-blTKtNfhTZyJHwIOq1P7HjtEmNnz/bL6dWr402veNm4=";
```
