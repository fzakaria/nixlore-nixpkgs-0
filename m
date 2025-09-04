From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.http-message-signatures: use pyproject, unbreak
Date: Thu, 04 Sep 2025 20:59:12 +0000
Message-ID: <439960.rc2323537491@nixpkgs.nixlore.dev>
In-Reply-To: <439960.patch.ae853b8f6a0c@nixpkgs.nixlore.dev>
References: <439960@nixpkgs.nixlore.dev> <439960.patch.ae853b8f6a0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439960#discussion_r2323537491
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/http-message-signatures/default.nix b/pkgs/development/python-modules/http-message-signatures/default.nix
> @@ -24,11 +24,13 @@ buildPythonPackage rec {
> [...]
>  
> -  nativeBuildInputs = [ setuptools-scm ];
> +  build-system = [
> +    hatchling
> +    hatch-vcs
> +  ];
>  
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
