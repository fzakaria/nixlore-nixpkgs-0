From: "paotsaq" <paotsaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Refactor/readme and stylesheet
Date: Sun, 18 Oct 2026 03:25:59 +0000
Message-ID: <572065.rc4305560848@nixpkgs.nixlore.dev>
In-Reply-To: <572065.rc4232310304@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev> <572065.rc4232310304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065#discussion_r4305560848
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -197,110 +76,11 @@ Watermelon
> [...]
> -## Reference {#foo-reference}
> -
> -### `buildFooPackage` {#foo-buildFooPackage}
> -
> -Builds a Foo application from source.
> -
> -#### Inputs {#foo-buildFooPackage-inputs}
> +The Nixpkgs manual follows a set of conventions.

Only now did I realise how confusing it is that Nixpkgs has a meaning both as _manual_ and _repository_... 

In the current state of `doc/README.md`, all NixOS references are incidental, and I suppose this is intended as the NixOS manual lives elsewhere (`nixos/doc`)... even though [it refers back to this file](https://nixos.org/manual/nixos/unstable/#chap-contributing).

I think that your suggested rewording  _(all documentation within the Nixpkgs repository_) works really well to cover _all manuals_, but, as of now, it's never clear in this document (especially reading top to bottom) that there exists more than one manual.

This tension is something I personally struggle with, because `nixpkgs/doc` seems to be the natural place to look for docs on `nixpkgs` the repo. By making `nixpkgs/doc/README.md` mention _all documentation within the Nixpkgs repository_, it seems like it would be an entry point for the documentation of the repository.

I don't want to derail this PR into the structure of all the documentation of the repo (although I'd be happy to discuss it!), and I just want to make sure we are on the same page. I think `nixpkgs/doc/README.md` should definitely be a reference _towards documentation in the repository_ (including Nixpkgs manual _and_ NixOS manual).
