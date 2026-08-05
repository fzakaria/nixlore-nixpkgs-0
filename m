From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.cdcs: disable failing tests
Date: Wed, 05 Aug 2026 20:49:49 +0000
Message-ID: <548698.rc3723919579@nixpkgs.nixlore.dev>
In-Reply-To: <548698.patch.b7b76ef7785e@nixpkgs.nixlore.dev>
References: <548698@nixpkgs.nixlore.dev> <548698.patch.b7b76ef7785e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548698#discussion_r3723919579
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cdcs/default.nix b/pkgs/development/python-modules/cdcs/default.nix
> @@ -50,8 +50,8 @@ buildPythonPackage rec {
>    meta = {
>      description = "Python client for performing REST calls to configurable data curation system (CDCS) databases";
>      homepage = "https://github.com/usnistgov/pycdcs";
> -    changelog = "https://github.com/usnistgov/pycdcs/releases/tag/v${version}";
> +    changelog = "https://github.com/usnistgov/pycdcs/releases/tag/v${finalAttrs.src.tag}";

Drop leading v?
