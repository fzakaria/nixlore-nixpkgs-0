From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.autodoc-pydantic: init at 2.2.0
Date: Fri, 12 Jun 2026 11:41:25 +0000
Message-ID: <457805.rc3403056889@nixpkgs.nixlore.dev>
In-Reply-To: <457805.patch.4a1c0b6fa915@nixpkgs.nixlore.dev>
References: <457805@nixpkgs.nixlore.dev> <457805.patch.4a1c0b6fa915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457805#discussion_r3403056889
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autodoc-pydantic/default.nix b/pkgs/development/python-modules/autodoc-pydantic/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "autodoc-pydantic";
> +  version = "2.2.0";
> +  pyproject = true;
> +

```suggestion
  __structuredAttrs = true;

```
