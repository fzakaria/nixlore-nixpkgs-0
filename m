From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nltk: 3.9.1 -> 3.9.2
Date: Tue, 09 Dec 2025 16:43:35 +0000
Message-ID: <467622.rc2603461143@nixpkgs.nixlore.dev>
In-Reply-To: <467622.patch.ee3b06bb769b@nixpkgs.nixlore.dev>
References: <467622@nixpkgs.nixlore.dev> <467622.patch.ee3b06bb769b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467622#discussion_r2603461143
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nltk/default.nix b/pkgs/development/python-modules/nltk/default.nix
> @@ -22,14 +22,14 @@
>  
>  buildPythonPackage rec {
>    pname = "nltk";
> -  version = "3.9.1";
> +  version = "3.9.2";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
and use `build-system`
