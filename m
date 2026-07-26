From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.metbrewer: init at 0-unstable-2025-01-03
Date: Sun, 26 Jul 2026 09:02:52 +0000
Message-ID: <536963.rc3652147988@nixpkgs.nixlore.dev>
In-Reply-To: <536963.rc3611514559@nixpkgs.nixlore.dev>
References: <536963@nixpkgs.nixlore.dev> <536963.rc3611514559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536963#discussion_r3652147988
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metbrewer/default.nix b/pkgs/development/python-modules/metbrewer/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  version = "1,0.2";
> +  format = "setuptools";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "BlakeRMills";
> +    repo = "MetBrewer";
> +    rev = "${finalAttrs.version}";

@grandjeanlab this is still wrong - I'm sure there's no `0-unstable-2025-01-03` tag on the upstream GitHub repo. Just use a commit hash now.
