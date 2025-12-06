From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.coloraide: 5.1 -> 6.1
Date: Sat, 06 Dec 2025 21:11:10 +0000
Message-ID: <468520.rc2595467726@nixpkgs.nixlore.dev>
In-Reply-To: <468520.patch.6d48522bc743@nixpkgs.nixlore.dev>
References: <468520@nixpkgs.nixlore.dev> <468520.patch.6d48522bc743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468520#discussion_r2595467726
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coloraide/default.nix b/pkgs/development/python-modules/coloraide/default.nix
> @@ -1,21 +1,24 @@
> [...]
>    pyproject = true;
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-DfBmpjbb2EgZgfrEkCQNPtkGtANDx8AXErPfVC8rJ1A=";
> +  src = fetchFromGitHub {
> +    owner = "facelessuser";
> +    repo = pname;

```suggestion
    repo = "coloraide";
```
https://github.com/NixOS/nixpkgs/issues/277994
