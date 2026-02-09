From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.redbaron: disable failing test
Date: Mon, 09 Feb 2026 14:53:49 +0000
Message-ID: <486978.rc2783088036@nixpkgs.nixlore.dev>
In-Reply-To: <486978.patch.1acb6191d574@nixpkgs.nixlore.dev>
References: <486978@nixpkgs.nixlore.dev> <486978.patch.1acb6191d574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486978#discussion_r2783088036
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/redbaron/default.nix b/pkgs/development/python-modules/redbaron/default.nix
> @@ -23,6 +23,8 @@ buildPythonPackage rec {
>      rm tests/test_bounding_box.py
>    ''; # error about fixtures
>  
> +  disabledTests = [ "test_no_pygments" ]; # some tests about formatting of the help message

```suggestion
  disabledTests = [ 
    # some tests about formatting of the help message
    "test_no_pygments" 
  ]; 
```
