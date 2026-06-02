From: "dvcorreia" <dvcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.docling-parse: 5.0.0 -> 6.2.0
Date: Tue, 02 Jun 2026 17:56:43 +0000
Message-ID: <527148.rc3343341688@nixpkgs.nixlore.dev>
In-Reply-To: <527148.rc3342568959@nixpkgs.nixlore.dev>
References: <527148@nixpkgs.nixlore.dev> <527148.rc3342568959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527148#discussion_r3343341688
X-GitHub-Login: dvcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
> @@ -13,24 +13,26 @@
> [...]
>    tabulate,
>    pillow,
>    pydantic,
>    docling-core,
> -  pytestCheckHook,
>  }:
>  
>  buildPythonPackage rec {

For `docling-parse` there are no missing dependencies. The issue is in packages consuming `docling-parse`. 
Just to double check, is it fine to change consumer packages in this PR? There will be some significant changes. If yes, how do you usually name this kind of PRs?

TBH, I thought about refactoring to the `finalAttrs` here, but I was intentionally keeping changes to a minimum and panning to come back to it in subsequent PR, but I'm being dumb. I will adjust it shortly, thanks a lot for the review 🙇
