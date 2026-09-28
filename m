From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Mon, 28 Sep 2026 15:06:27 +0000
Message-ID: <567803.rc4123760325@nixpkgs.nixlore.dev>
In-Reply-To: <567803.patch.7c280f091ae8@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.patch.7c280f091ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4123760325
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
> +
> +There are [Unstable (from master)](https://nixos.org/manual/nixpkgs/unstable/) and [Stable (from latest release)](https://nixos.org/manual/nixpkgs/stable/) renderings.

This not exactly correct, and the use of terms has potential for creating confusion. Please check https://nix.dev/concepts/faq#which-channel-branch-should-i-use for terminology.

Also the parentheses are distracting.


What could work:

```suggestion
There are renderings for the [rolling release](https://nixos.org/manual/nixpkgs/unstable/) and [latest stable release](https://nixos.org/manual/nixpkgs/stable/).
```
