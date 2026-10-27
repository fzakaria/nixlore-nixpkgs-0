From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rdkit: fix hash for `yaehmop`
Date: Tue, 27 Oct 2026 12:43:49 +0000
Message-ID: <579551.rc4388792994@nixpkgs.nixlore.dev>
In-Reply-To: <579551.patch.edfb9fbdd57d@nixpkgs.nixlore.dev>
References: <579551@nixpkgs.nixlore.dev> <579551.patch.edfb9fbdd57d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579551#discussion_r4388792994
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
> @@ -33,21 +32,11 @@ let
> [...]
> -          --replace-fail \
> -            "cmake_minimum_required(VERSION 3.0)" \
> -            "cmake_minimum_required(VERSION 3.5)"
> -      '';
> +    yaehmop = fetchFromGitHub {
> +      owner = "greglandrum";
> +      repo = "yaehmop";
> +      rev = "v2025.03.1";

```suggestion
      tag = "v2025.03.1";
```
