From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioimaplib: patch tests for Python 3.14
Date: Mon, 19 Jan 2026 23:20:12 +0000
Message-ID: <480424.rc2706303471@nixpkgs.nixlore.dev>
In-Reply-To: <480424.rc2706246584@nixpkgs.nixlore.dev>
References: <480424@nixpkgs.nixlore.dev> <480424.rc2706246584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480424#discussion_r2706303471
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioimaplib/default.nix b/pkgs/development/python-modules/aioimaplib/default.nix
> @@ -24,6 +25,11 @@ buildPythonPackage rec {
>      hash = "sha256-njzSpKPis033eLoRKXL538ljyMOB43chslio1wodrKU=";
>    };
>  
> +  patches = lib.optionals (pythonAtLeast "3.14") [

Done.
