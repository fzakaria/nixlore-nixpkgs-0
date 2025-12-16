From: "inisis" <inisis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: fix many missing srcs in python3Packages
Date: Tue, 16 Dec 2025 09:22:54 +0000
Message-ID: <470777.rc2622469184@nixpkgs.nixlore.dev>
In-Reply-To: <470777.rc2620855107@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev> <470777.rc2620855107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777#discussion_r2622469184
X-GitHub-Login: inisis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnxslim/default.nix b/pkgs/development/python-modules/onnxslim/default.nix
> @@ -18,11 +18,12 @@ buildPythonPackage rec {
> [...]
>    pyproject = true;
>  
> -  src = fetchFromGitHub {
> -    owner = "inisis";
> -    repo = "OnnxSlim";
> -    tag = "v${version}";
> -    hash = "sha256-xLT00z9zeO4o5JN9W+5AfpANjc2+qAtFNnncLJptCoA=";
> +  # moving to pypi due to missing github release

Fetch from pypi seems to be a good idea, I somehow removed all the previous release tags.
