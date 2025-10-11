From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tt-topology: init at 1.2.13
Date: Sat, 11 Oct 2025 16:41:25 +0000
Message-ID: <444742.rc2423038306@nixpkgs.nixlore.dev>
In-Reply-To: <444742.rc2423034202@nixpkgs.nixlore.dev>
References: <444742@nixpkgs.nixlore.dev> <444742.rc2423034202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444742#discussion_r2423038306
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tt-topology/default.nix b/pkgs/development/python-modules/tt-topology/default.nix

Also, if it is an _application_, you can additionally
```sh
mkdir pkgs/by-name/tt/tt-topology
echo "{ python3Packages }: with python3Packages; toPythonApplication tt-topology" > pkgs/by-name/tt/tt-topology/package.nix
```
(not strictly required)
