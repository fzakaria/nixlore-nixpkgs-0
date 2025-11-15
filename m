From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.iminuit: 2.31.3 -> 2.32.0
Date: Sat, 15 Nov 2025 05:17:55 +0000
Message-ID: <461799.rc2529586898@nixpkgs.nixlore.dev>
In-Reply-To: <461799.patch.f3b59117d039@nixpkgs.nixlore.dev>
References: <461799@nixpkgs.nixlore.dev> <461799.patch.f3b59117d039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461799#discussion_r2529586898
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iminuit/default.nix b/pkgs/development/python-modules/iminuit/default.nix
> @@ -20,12 +20,12 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-/7Oust4mxADQr/fit0V/ZM1gmklMRe5Xnv/ugbG8XXg=";
> +    hash = "sha256-oys00YZllZvnWta9sd2ARZu5RGbGK0VWMcAFaKzN99I=";
>    };
>  
>    nativeBuildInputs = [

```suggestion
  build-system = [
```
