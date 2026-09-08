From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.davey package init 0.1.5
Date: Tue, 08 Sep 2026 00:22:41 +0000
Message-ID: <507646.rc3953324713@nixpkgs.nixlore.dev>
In-Reply-To: <507646.patch.004b9fc66349@nixpkgs.nixlore.dev>
References: <507646@nixpkgs.nixlore.dev> <507646.patch.004b9fc66349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507646#discussion_r3953324713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/davey/default.nix b/pkgs/development/python-modules/davey/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  fetchFromGitHub,
> +  rustPlatform,
> +  maturin,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "davey";
> +  version = "0.1.5";

```suggestion
  version = "0.1.5";
  pyproject = true;

```
