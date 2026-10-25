From: "Kyubai" <Kyubai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dfir-ntfs: init at 1.1.19
Date: Sun, 25 Oct 2026 13:08:01 +0000
Message-ID: <456982.rc4370944306@nixpkgs.nixlore.dev>
In-Reply-To: <456982.rc4370919119@nixpkgs.nixlore.dev>
References: <456982@nixpkgs.nixlore.dev> <456982.rc4370919119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456982#discussion_r4370944306
X-GitHub-Login: Kyubai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/df/dfir_ntfs/package.nix b/pkgs/by-name/df/dfir_ntfs/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  python3Packages,
> +}:
> +
> +python3Packages.buildPythonPackage rec {

The package exports multiple modules, which other packages/tools should be able to use.
