From: "paotsaq" <paotsaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Refactor/readme and stylesheet
Date: Mon, 12 Oct 2026 08:14:45 +0000
Message-ID: <572065.rc4245910651@nixpkgs.nixlore.dev>
In-Reply-To: <572065.rc4232310304@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev> <572065.rc4232310304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065#discussion_r4245910651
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

I thought I had left a comment here – maybe it did not go through...

This document is about the Nixpkgs manual (`# Contributing to the Nixpkgs manual`), in the `nixpkgs` repo; I did not want to unnecessarily extend the scope of the instructions.

But I agree that convention should be as general as possible, and the `styleguide.md` should be applicable across projects.

If we make the change for this to be a general convention, it acts as a _source of truth_ for docs (which is good!); would then `docs.nixos.org` point here for documentation instructions/conventions (at some point)?
