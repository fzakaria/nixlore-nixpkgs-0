From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-burnin: 0.4.0 -> 0.4.4
Date: Sun, 04 Oct 2026 09:06:02 +0000
Message-ID: <569942.rc4176877111@nixpkgs.nixlore.dev>
In-Reply-To: <569942.patch.3d21a0f3e5ef@nixpkgs.nixlore.dev>
References: <569942@nixpkgs.nixlore.dev> <569942.patch.3d21a0f3e5ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569942#discussion_r4176877111
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-burnin/package.nix b/pkgs/by-name/tt/tt-burnin/package.nix
> @@ -1,27 +1,27 @@
> [...]
>    versionCheckHook,
>  }:
> -python3Packages.buildPythonApplication (finalAttrs: {
> +python313Packages.buildPythonApplication (finalAttrs: {
>    pname = "tt-burnin";
> -  version = "0.4.0";
> +  version = "0.4.4";
>    pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
