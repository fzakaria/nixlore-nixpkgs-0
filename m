From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ipykernel: 7.1.0 -> 7.3.0
Date: Fri, 21 Aug 2026 06:52:32 +0000
Message-ID: <553922.rc3827999919@nixpkgs.nixlore.dev>
In-Reply-To: <553922.patch.d3b85bcbe51f@nixpkgs.nixlore.dev>
References: <553922@nixpkgs.nixlore.dev> <553922.patch.d3b85bcbe51f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553922#discussion_r3827999919
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipykernel/default.nix b/pkgs/development/python-modules/ipykernel/default.nix
> @@ -22,14 +22,14 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "ipykernel";
> -  version = "7.1.0";
> +  version = "7.3.0";
>    pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
