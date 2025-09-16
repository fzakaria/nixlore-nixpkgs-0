From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.subliminal: fix build, python3Packages.knowit: init at 0.5.11
Date: Tue, 16 Sep 2025 04:01:12 +0000
Message-ID: <437373.rc2350674446@nixpkgs.nixlore.dev>
In-Reply-To: <437373.rc2346958743@nixpkgs.nixlore.dev>
References: <437373@nixpkgs.nixlore.dev> <437373.rc2346958743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437373#discussion_r2350674446
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/knowit/matroska_tests.patch b/pkgs/development/python-modules/knowit/matroska_tests.patch
> @@ -0,0 +1,25 @@
> [...]
> +-import requests
> + import yaml
> + from yaml.constructor import Constructor
> + 
> +@@ -103,8 +101,7 @@ class MediaFiles(object):
> + 
> +         # download matroska test suite
> +         if not os.path.exists(data_path) or len(os.listdir(data_path)) != 8:

That's a good catch! It is totally possible to skip the patch after all <3
