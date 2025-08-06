From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fido2: skip device tests
Date: Wed, 06 Aug 2025 01:36:27 +0000
Message-ID: <431308.rc2255662299@nixpkgs.nixlore.dev>
In-Reply-To: <431308.patch.01fa4c86df52@nixpkgs.nixlore.dev>
References: <431308@nixpkgs.nixlore.dev> <431308.patch.01fa4c86df52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431308#discussion_r2255662299
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fido2/default.nix b/pkgs/development/python-modules/fido2/default.nix
> @@ -33,7 +30,10 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> -  unittestFlagsArray = [ "-v" ];
> +  pytestFlagsArray = [

```suggestion
  pytestFlags = [
```
