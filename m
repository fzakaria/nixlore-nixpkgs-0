From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.timezonefinder: 8.0.0 -> 8.1.0
Date: Sun, 23 Nov 2025 17:46:13 +0000
Message-ID: <464127.rc2554226899@nixpkgs.nixlore.dev>
In-Reply-To: <464127.patch.ef50d867531e@nixpkgs.nixlore.dev>
References: <464127@nixpkgs.nixlore.dev> <464127.patch.ef50d867531e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464127#discussion_r2554226899
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/timezonefinder/default.nix b/pkgs/development/python-modules/timezonefinder/default.nix
> @@ -60,12 +62,12 @@ buildPythonPackage rec {
>      "tests/utils_test.py"
>    ];
>  
> -  meta = with lib; {

This is okay though as it's a treewide policy: https://github.com/NixOS/nixpkgs/issues/208242
