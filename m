From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dfir-ntfs: init at 1.1.19
Date: Wed, 31 Dec 2025 16:45:59 +0000
Message-ID: <456982.rc2655641682@nixpkgs.nixlore.dev>
In-Reply-To: <456982.patch.274c4e7b0445@nixpkgs.nixlore.dev>
References: <456982@nixpkgs.nixlore.dev> <456982.patch.274c4e7b0445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456982#discussion_r2655641682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dfir_ntfs/default.nix b/pkgs/development/python-modules/dfir_ntfs/default.nix
> @@ -0,0 +1,44 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  python3,
> +  runCommand,
> +}:
> +python3.pkgs.buildPythonPackage rec {
> +  pname = "dfir_ntfs";

```suggestion
  pname = "dfir-ntfs";
```
