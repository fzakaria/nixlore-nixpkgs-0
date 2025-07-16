From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Wed, 16 Jul 2025 19:33:20 +0000
Message-ID: <425831.rc2211374547@nixpkgs.nixlore.dev>
In-Reply-To: <425831.patch.7288dfa6c204@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.patch.7288dfa6c204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2211374547
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -1,51 +1,41 @@
> [...]
> +[6]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package
> +[7]: https://github.com/Mic92/nixpkgs-review#usage
> +
> +[nixos-25.11]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md
> +[nixpkgs-25.11]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md
> +
> +[A]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
> +[B]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

These ones could be named to match their display text, meaning the shorthand syntax could be used:

```md
Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and others READMEs.
```


```suggestion
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
```
