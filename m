From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.torchao, python3Packages.torchtune: disable tests that fail on darwin, adopt
Date: Wed, 24 Dec 2025 01:44:25 +0000
Message-ID: <471546.rc2644577119@nixpkgs.nixlore.dev>
In-Reply-To: <471546.rc2644465614@nixpkgs.nixlore.dev>
References: <471546@nixpkgs.nixlore.dev> <471546.rc2644465614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471546#discussion_r2644577119
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/executorch/default.nix b/pkgs/development/python-modules/executorch/default.nix
> @@ -200,6 +200,8 @@ buildPythonPackage rec {
>      badPlatforms = [
>        # Many tests segfault. Supporting this platform will need additional work
>        "aarch64-linux"
> +      "aarch64-darwin"
> +      "x86_64-darwin"

Updated as requested.
