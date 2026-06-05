From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tt-smi: 3.0.30 -> 5.2.0
Date: Fri, 05 Jun 2026 22:07:39 +0000
Message-ID: <528593.rc3365642312@nixpkgs.nixlore.dev>
In-Reply-To: <528593.patch.25dfa100da30@nixpkgs.nixlore.dev>
References: <528593@nixpkgs.nixlore.dev> <528593.patch.25dfa100da30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528593#discussion_r3365642312
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-smi/package.nix b/pkgs/by-name/tt/tt-smi/package.nix
> @@ -4,17 +4,18 @@
> [...]
>    versionCheckHook,
> +  tt-umd,
>  }:
>  python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "tt-smi";
> -  version = "3.0.30";
> +  version = "5.2.0";
>    pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
