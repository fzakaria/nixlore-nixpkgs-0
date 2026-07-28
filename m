From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{natto-py,openepub,subtitle-parser}: init; lute3: init at 3.10.1
Date: Tue, 28 Jul 2026 19:17:08 +0000
Message-ID: <504804.rc3668513561@nixpkgs.nixlore.dev>
In-Reply-To: <504804.rc3007307693@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev> <504804.rc3007307693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804#discussion_r3668513561
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/subtitle-parser/default.nix b/pkgs/development/python-modules/subtitle-parser/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "tests.py"
> +  ];
> +
> +  pythonImportsCheck = [ "subtitle_parser" ];
> +
> +  meta = {
> +    homepage = "https://github.com/remram44/subtitle-parser";
> +    changelog = "https://raw.githubusercontent.com/remram44/subtitle-parser/refs/tags/v${version}/CHANGELOG.md";

Applied (via `finalAttrs.src.tag`); URL verified 200.
