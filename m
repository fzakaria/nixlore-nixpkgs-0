From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.boltztrap2: enable tests
Date: Fri, 07 Nov 2025 18:18:13 +0000
Message-ID: <458720.rc2504892756@nixpkgs.nixlore.dev>
In-Reply-To: <458720.patch.0e70d3eab38d@nixpkgs.nixlore.dev>
References: <458720@nixpkgs.nixlore.dev> <458720.patch.0e70d3eab38d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458720#discussion_r2504892756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boltztrap2/default.nix b/pkgs/development/python-modules/boltztrap2/default.nix
> @@ -26,12 +27,11 @@ buildPythonPackage rec {
> [...]
> -  src = fetchPypi {
> -    pname = "boltztrap2";
> -    inherit version;
> -    hash = "sha256-JUIGh/6AF+xYLmF3QN47/A5E9zPKdhO2lhn97giZJ48=";
> +  src = fetchFromGitLab {
> +    owner = "sousaw";
> +    repo = "BoltzTraP2";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
