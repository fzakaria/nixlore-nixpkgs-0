From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Mon, 27 Apr 2026 20:04:00 +0000
Message-ID: <477149.rc3149868400@nixpkgs.nixlore.dev>
In-Reply-To: <477149.rc3143583800@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.rc3143583800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r3149868400
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -237,29 +292,21 @@ the overrides for packages in the package set.
>  ```nix
>  with import <nixpkgs> { };

> Really?

It is documented in [`doc/README.md`](https://github.com/NixOS/nixpkgs/tree/25.11/doc#callouts-and-examples).

> There are many other examples starting with `with import <nixpkgs> { };` in the docs now. If that bothers to anyone I'd let them make the examples consistent.

Okay. That sounds like a valid reason to defer example styling change to a separate PR.
