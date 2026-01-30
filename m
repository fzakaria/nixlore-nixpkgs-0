From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.litex-boards: init 2025.12
Date: Fri, 30 Jan 2026 13:02:56 +0000
Message-ID: <480895.rc2746166693@nixpkgs.nixlore.dev>
In-Reply-To: <480895.patch.6bc3ef2dcfef@nixpkgs.nixlore.dev>
References: <480895@nixpkgs.nixlore.dev> <480895.patch.6bc3ef2dcfef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480895#discussion_r2746166693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythondata-software-compiler_rt/default.nix b/pkgs/development/python-modules/pythondata-software-compiler_rt/default.nix
> @@ -0,0 +1,30 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  setuptools,
> +}:
> +buildPythonPackage rec {
> +  pname = "pythondata-software-compiler_rt";

```suggestion
  pname = "pythondata-software-compiler-rt";
```
