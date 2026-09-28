From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Mon, 28 Sep 2026 12:59:16 +0000
Message-ID: <567803.rc4122411312@nixpkgs.nixlore.dev>
In-Reply-To: <567803.patch.7c280f091ae8@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.patch.7c280f091ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4122411312
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -1,561 +1,45 @@
>  # Contributing to the Nixpkgs manual
>  
> -This directory houses the source files for the Nixpkgs manual.
> +This directory houses the source files for the Nixpkgs manual, including [Getting Started](https://github.com/NixOS/nixpkgs/tree/master/doc/getting-started) guides, [Onboarding guides](https://github.com/nixOS/nixpkgs/blob/master/doc/using-nixpkgs.md) for using Nixpkgs, and the [language frameworks](https://github.com/NixOS/nixpkgs/tree/master/doc/languages-frameworks) it ships.

```suggestion
This directory houses the source files for the Nixpkgs manual, including 
- [Getting Started](https://github.com/NixOS/nixpkgs/tree/master/doc/getting-started) guides
- [Onboarding guides](https://github.com/nixOS/nixpkgs/blob/master/doc/using-nixpkgs.md) for using Nixpkgs
- [Language frameworks](https://github.com/NixOS/nixpkgs/tree/master/doc/languages-frameworks) shipped with Nixpkgs.
```

Making it a list makes it both easier to scan and easier to edit later.
