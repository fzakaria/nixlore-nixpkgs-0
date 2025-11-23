From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.timezonefinder: 8.0.0 -> 8.1.0
Date: Sun, 23 Nov 2025 00:49:03 +0000
Message-ID: <464127.rc2553595947@nixpkgs.nixlore.dev>
In-Reply-To: <464127.rc2553408513@nixpkgs.nixlore.dev>
References: <464127@nixpkgs.nixlore.dev> <464127.rc2553408513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464127#discussion_r2553595947
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/timezonefinder/default.nix b/pkgs/development/python-modules/timezonefinder/default.nix
> @@ -60,12 +62,12 @@ buildPythonPackage rec {
>      "tests/utils_test.py"
>    ];
>  
> -  meta = with lib; {
> -    description = "Module for finding the timezone of any point on earth (coordinates) offline";
> +  meta = {
> +    description = "Find the timezone of any point on earth (coordinates) offline";

Being a python module is implied.  It's under `python3Packages`, of course it's a python module.
