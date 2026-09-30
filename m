From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Wed, 30 Sep 2026 17:48:12 +0000
Message-ID: <567803.rc4147611533@nixpkgs.nixlore.dev>
In-Reply-To: <567803.patch.7c280f091ae8@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.patch.7c280f091ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4147611533
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -1,6 +1,12 @@
>  # Contributing to the Nixpkgs manual
>  
> -This directory houses the source files for the Nixpkgs manual.
> +This directory houses the source files for the Nixpkgs manual, including
> +
> +- [Getting Started](https://github.com/NixOS/nixpkgs/tree/master/doc/getting-started) guides
> +- [Onboarding guides](https://github.com/nixOS/nixpkgs/blob/master/doc/using-nixpkgs.md) for using Nixpkgs
> +- [Language frameworks](https://github.com/NixOS/nixpkgs/tree/master/doc/languages-frameworks) shipped with Nixpkgs.

These should probably be relative links. We'd only need absolute links if this document was also rendered elsewhere (such as on the docs website). Using relative links works better when reading on a non-default branch, for example.
