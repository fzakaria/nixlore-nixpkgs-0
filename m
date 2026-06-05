From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tt-smi: 3.0.30 -> 5.2.0
Date: Fri, 05 Jun 2026 22:07:29 +0000
Message-ID: <528593.rc3365641730@nixpkgs.nixlore.dev>
In-Reply-To: <528593.patch.77bdaafa0db6@nixpkgs.nixlore.dev>
References: <528593@nixpkgs.nixlore.dev> <528593.patch.77bdaafa0db6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528593#discussion_r3365641730
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyluwen/default.nix b/pkgs/development/python-modules/pyluwen/default.nix
> @@ -7,24 +7,24 @@
> [...]
>    protobuf_30,
>  }:
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "pyluwen";
> -  version = "0.7.11";
> +  version = "0.8.5";
>    pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
