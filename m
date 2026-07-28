From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{natto-py,openepub,subtitle-parser}: init; lute3: init at 3.10.1
Date: Tue, 28 Jul 2026 19:17:10 +0000
Message-ID: <504804.rc3668513773@nixpkgs.nixlore.dev>
In-Reply-To: <504804.rc3007309612@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev> <504804.rc3007309612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804#discussion_r3668513773
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openepub/default.nix b/pkgs/development/python-modules/openepub/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  fetchFromGitHub,
> +  hatchling,
> +  beautifulsoup4,
> +  xmltodict,
> +  pytestCheckHook,
> +}:
> +let
> +  version = "0.0.9";

Removed. All four packages now use the `finalAttrs` form with `version` as a normal attribute, which is also what makes the `finalAttrs.src.tag` changelogs you suggested work.
