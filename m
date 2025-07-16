From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Wed, 16 Jul 2025 19:37:11 +0000
Message-ID: <425831.rc2211381232@nixpkgs.nixlore.dev>
In-Reply-To: <425831.patch.7288dfa6c204@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.patch.7288dfa6c204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2211381232
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -1,51 +1,41 @@
> [...]
> +[3]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
> +[4]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
> +[5]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
> +[6]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package
> +[7]: https://github.com/Mic92/nixpkgs-review#usage
> +
> +[nixos-25.11]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md
> +[nixpkgs-25.11]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md

These are already named 🎉 

I'd probably add `rl` to indicate these relate to release notes:


```suggestion
[nixos-rl-25.11]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md
[nixpkgs-rl-25.11]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md
```

Or use the actual text as the link name, allowing the shorthand syntax to be used elsewhere:


```suggestion
[NixOS 25.11 Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md
[Nixpkgs 25.11 Release Notes]]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md
```

----

Further, if we're no longer linking to the "backport" release notes (currently 25.05), I think we can drop the release from the link text/name. That way we only need to update the link target, not the link text, when bumping releases:


```suggestion
[nixos-rl]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md
[nixpkgs-rl]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md
```

or


```suggestion
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md
[Nixpkgs Release Notes]]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md
```
