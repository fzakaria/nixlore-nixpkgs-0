From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openai: 2.33.0 -> 2.41.1
Date: Mon, 18 May 2026 06:08:22 +0000
Message-ID: <520204.c4474849537@nixpkgs.nixlore.dev>
In-Reply-To: <520204@nixpkgs.nixlore.dev>
References: <520204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520204#issuecomment-4474849537
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes eval failure, apparently
> error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "openai" at /nix/store/wizk66xkw8plq7sj1nncfsl9fzs1npza-source/pkgs/by-name/pd/pdftitle/package.nix:5, did you mean "openal", "openvi" or "openafs"?'
