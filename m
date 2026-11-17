From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove unused let in definitions
Date: Tue, 17 Nov 2026 16:24:19 +0000
Message-ID: <478796.rc4602475099@nixpkgs.nixlore.dev>
In-Reply-To: <478796.patch.36566fd9509b@nixpkgs.nixlore.dev>
References: <478796@nixpkgs.nixlore.dev> <478796.patch.36566fd9509b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478796#discussion_r4602475099
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
> @@ -504,20 +490,6 @@ let
> [...]
> -        buildPythonPackage (finalAttrs: {
> -          pname = "python-package-stub";
> -          version = "0.1.0";
> -          pyproject = true;
> -          src = emptyDirectory;
> -          meta.problems.unsupportedPython = { };
> -        })
> -      ) { };

Do not delete, this is an accidentally skipped test
