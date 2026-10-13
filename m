From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jupyterhub: 5.5.0 -> 6.0.1
Date: Tue, 13 Oct 2026 12:16:49 +0000
Message-ID: <573357.rc4258494435@nixpkgs.nixlore.dev>
In-Reply-To: <573357.patch.82358ef00bcb@nixpkgs.nixlore.dev>
References: <573357@nixpkgs.nixlore.dev> <573357.patch.82358ef00bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573357#discussion_r4258494435
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oauthenticator/default.nix b/pkgs/development/python-modules/oauthenticator/default.nix
> @@ -14,22 +14,26 @@
> [...]
>    traitlets,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "oauthenticator";
> -  version = "17.3.0";
> +  version = "17.4.0";
>    pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
