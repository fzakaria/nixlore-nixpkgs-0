From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] precice: 3.2.0-unstable-2025-05-23 -> 3.3.0; python3Packages.pyprecice: 3.2.1 -> 3.3.1
Date: Fri, 24 Oct 2025 23:09:22 +0000
Message-ID: <453610.rc2462189407@nixpkgs.nixlore.dev>
In-Reply-To: <453610.patch.052419cfd064@nixpkgs.nixlore.dev>
References: <453610@nixpkgs.nixlore.dev> <453610.patch.052419cfd064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453610#discussion_r2462189407
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyprecice/default.nix b/pkgs/development/python-modules/pyprecice/default.nix
> @@ -45,10 +40,12 @@ buildPythonPackage rec {
>      precice

`precice` should be `buildInputs`?
