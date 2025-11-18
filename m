From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-glightbox 0.4.0 -> 0.5.2
Date: Tue, 18 Nov 2025 13:01:35 +0000
Message-ID: <457858.rc2538123856@nixpkgs.nixlore.dev>
In-Reply-To: <457858.rc2506148250@nixpkgs.nixlore.dev>
References: <457858@nixpkgs.nixlore.dev> <457858.rc2506148250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457858#discussion_r2538123856
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/selectolax/default.nix b/pkgs/development/python-modules/selectolax/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "0.4.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "rushter";
> +    repo = "selectolax";
> +    rev = "v${version}";
> +    fetchSubmodules = true;

Hello,

Lexbor has been package by me at https://github.com/NixOS/nixpkgs/pull/425524 and I just submitted a PR to package Modest at https://github.com/NixOS/nixpkgs/pull/462886

Can you please review the latter so we can move on with this PR ?
