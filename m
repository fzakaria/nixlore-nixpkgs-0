From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wiktextract: init at 1.99.7-unstable-2026-03-26
Date: Sat, 28 Mar 2026 15:15:17 +0000
Message-ID: <441239.rc3004938436@nixpkgs.nixlore.dev>
In-Reply-To: <441239.rc3003763544@nixpkgs.nixlore.dev>
References: <441239@nixpkgs.nixlore.dev> <441239.rc3003763544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441239#discussion_r3004938436
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wikitextprocessor/default.nix b/pkgs/development/python-modules/wikitextprocessor/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  psutil,
> +  requests,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage {
> +  pname = "wikitextprocessor";
> +  version = "0.4.96-unstable-2025-09-04";

Because the Git tags for this project are not active—the most recent one dates back to 2021—unlike the Git commits, which date from March 2026. Additionally, the most recent Git tag does not correspond to the latest version of the project listed in the `pyproject.toml` file and on PyPI.
