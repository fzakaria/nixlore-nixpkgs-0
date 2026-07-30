From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.clarabel: enable tests
Date: Thu, 30 Jul 2026 22:55:20 +0000
Message-ID: <543381.rc3686811896@nixpkgs.nixlore.dev>
In-Reply-To: <543381.patch.d40e5f39f6de@nixpkgs.nixlore.dev>
References: <543381@nixpkgs.nixlore.dev> <543381.patch.d40e5f39f6de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543381#discussion_r3686811896
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clarabel/default.nix b/pkgs/development/python-modules/clarabel/default.nix
> @@ -8,21 +8,22 @@
> [...]
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "clarabel";
>    version = "0.11.1";
>    pyproject = true;
>  
>    src = fetchPypi {

Have you tried switching to `fetchFromGitHub`? If it doesn't work, just leave a comment explaining why.
