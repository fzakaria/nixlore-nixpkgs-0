From: "paotsaq" <paotsaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Thu, 01 Oct 2026 07:31:31 +0000
Message-ID: <567803.rc4152898832@nixpkgs.nixlore.dev>
In-Reply-To: <567803.rc4147611533@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.rc4147611533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4152898832
X-GitHub-Login: paotsaq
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

That makes sense – and the source becomes more readable. I implemented this!

---

On a separate note, I also wonder which links "deserve" a mention. I only refactored the current line:

```
Documentation about Nixpkgs belongs here. This includes getting started guides and onboarding guides for using Nixpkgs and the language frameworks it ships.
```

but I think it could be an opportunity to highlight important (or overlooked) entry-points to the docs. 

These are also fine, though!
