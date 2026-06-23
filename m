From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Tue, 23 Jun 2026 19:23:39 +0000
Message-ID: <514056.rc3462358874@nixpkgs.nixlore.dev>
In-Reply-To: <514056.patch.df1af8eb905c@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev> <514056.patch.df1af8eb905c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#discussion_r3462358874
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
> @@ -32,14 +32,13 @@ buildPythonPackage rec {
> [...]
> +    hash = "sha256-xOs4JyC0RD+4AaU0GN/wvUzXR4cW1c7Uk1BKZ1tNCf0=";
>    };
>  
> -  # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/issues/4322
> -  postPatch = ''
> -    substituteInPlace testsuite/meson.build \
> -      --replace-fail "['gstinit', 'test_gst_init.py']," ""
> -  '';

Last i checked this needs to stay
