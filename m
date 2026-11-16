From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.joblib: 1.5.3 -> 1.6.0
Date: Mon, 16 Nov 2026 16:48:06 +0000
Message-ID: <588941.rc4588677999@nixpkgs.nixlore.dev>
In-Reply-To: <588941.patch.0135387f4a67@nixpkgs.nixlore.dev>
References: <588941@nixpkgs.nixlore.dev> <588941.patch.0135387f4a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588941#discussion_r4588677999
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/joblib/default.nix b/pkgs/development/python-modules/joblib/default.nix
> @@ -26,19 +27,20 @@
> [...]
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "joblib";
> -  version = "1.5.3";
> +  version = "1.6.0";
>    pyproject = true;
>  
>    src = fetchPypi {

Can we switch to `fetchFromGitHub`?
If not, please add a comment above (e.g. `No tags on GitHub`).
