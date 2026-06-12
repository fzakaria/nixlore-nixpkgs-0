From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.beets-filetote: 1.1.1 -> 1.3.5, add returntoreality as maintainer
Date: Fri, 12 Jun 2026 08:13:35 +0000
Message-ID: <530492.rc3401741679@nixpkgs.nixlore.dev>
In-Reply-To: <530492.patch.0f063025b9b8@nixpkgs.nixlore.dev>
References: <530492@nixpkgs.nixlore.dev> <530492.patch.0f063025b9b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530492#discussion_r3401741679
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets-filetote/default.nix b/pkgs/development/python-modules/beets-filetote/default.nix
> @@ -70,7 +71,6 @@ buildPythonPackage rec {
>    disabledTestPaths = [
>      "tests/test_cli_operation.py"
>      "tests/test_pruning.py"

Have you by chance tested whether these tests pass now maybe?
