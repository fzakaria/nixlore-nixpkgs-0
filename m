From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pystemd: fix build
Date: Thu, 05 Mar 2026 11:19:04 +0000
Message-ID: <496825.rc2889358451@nixpkgs.nixlore.dev>
In-Reply-To: <496825.rc2889254769@nixpkgs.nixlore.dev>
References: <496825@nixpkgs.nixlore.dev> <496825.rc2889254769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496825#discussion_r2889358451
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystemd/default.nix b/pkgs/development/python-modules/pystemd/default.nix
> @@ -50,6 +50,7 @@ buildPythonPackage rec {
>  
>    disabledTestPaths = [
>      "test_version.py" # Requires cstq which is not in nixpkgs
> +    "test_pickle.py"  # fails with "Could not open a bus to DBus"

done
