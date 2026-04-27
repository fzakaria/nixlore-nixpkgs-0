From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Mon, 27 Apr 2026 15:27:12 +0000
Message-ID: <477149.rc3148409199@nixpkgs.nixlore.dev>
In-Reply-To: <477149.rc3143583800@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.rc3143583800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r3148409199
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -237,29 +292,21 @@ the overrides for packages in the package set.
>  ```nix
>  with import <nixpkgs> { };

> I heard that the examples in the Nixpkgs Reference Manual are supposed to be `callPackage`-compatible.

Really? There are many other examples starting with `with import <nixpkgs> { };` in the docs now. If that bothers to anyone I'd let them make the examples consistent.
