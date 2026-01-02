From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: several fixes
Date: Fri, 02 Jan 2026 18:30:12 +0000
Message-ID: <475389.rc2658209873@nixpkgs.nixlore.dev>
In-Reply-To: <475389@nixpkgs.nixlore.dev>
References: <475389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475389#discussion_r2658209873
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/extract-msg/default.nix b/pkgs/development/python-modules/extract-msg/default.nix
> @@ -1,42 +1,43 @@
> [...]
>    ebcdic,
> -  fetchFromGitHub,
>    olefile,
> -  pytestCheckHook,
> -  pythonOlder,
>    red-black-tree-mod,
>    rtfde,
> -  setuptools,

Why are we moving things around when alphabetical ordering is perfectly fine?
