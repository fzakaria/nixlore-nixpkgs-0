From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Tue, 23 Jun 2026 19:22:07 +0000
Message-ID: <514056.rc3462348801@nixpkgs.nixlore.dev>
In-Reply-To: <514056.rc3446544275@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev> <514056.rc3446544275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#discussion_r3462348801
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
> @@ -21,7 +21,7 @@
>  
>  buildPythonPackage rec {
>    pname = "gst-python";
> -  version = "1.26.11";
> +  version = "1.28.4";

thats exactly what i did, replacing `src = lib.cleanSource /home/grimmauld/coding/gstreamer/subprojects/...;`
