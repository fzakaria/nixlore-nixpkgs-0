From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Python.gst-python: fixes, gst_all_1.gst-plugins-rs: disable broken test on Darwin
Date: Sat, 04 Oct 2025 18:02:18 +0000
Message-ID: <448371.rc2404116610@nixpkgs.nixlore.dev>
In-Reply-To: <448371.rc2403870704@nixpkgs.nixlore.dev>
References: <448371@nixpkgs.nixlore.dev> <448371.rc2403870704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448371#discussion_r2404116610
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
> @@ -70,6 +77,10 @@ buildPythonPackage rec {
>      pygobject3
>    ];
>  
> +  env = {
> +    TESTCASE = "test_types";

Looks like a stray copy and paste from another project. I'll remove it.
