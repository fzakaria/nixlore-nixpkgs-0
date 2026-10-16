From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/release-notes: mention `nixos-version` changes
Date: Fri, 16 Oct 2026 12:14:30 +0000
Message-ID: <574600.rc4294532423@nixpkgs.nixlore.dev>
In-Reply-To: <574600.patch.c00d09043a25@nixpkgs.nixlore.dev>
References: <574600@nixpkgs.nixlore.dev> <574600.patch.c00d09043a25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574600#discussion_r4294532423
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -227,6 +227,8 @@
>  
>  - `gh-actions-cache` has been removed since its functionality has been integrated directly into `gh` (`gh cache`). See [upstream readme](https://github.com/actions/gh-actions-cache).
>  
> +- `nixos-rebuild list-generations` now obtains generation metadata from each generation's `nixos-version --json` output. For generations built before this change, the kernel version is reported as `Unknown` and specialisations are listed as empty, even when specialisations are present.

```suggestion
- `nixos-rebuild list-generations` now obtains generations' metadata from their respective `nixos-version --json` outputs. For generations built before this change, the kernel version is reported as `Unknown` and specialisations are listed as empty, even when specialisations are present.
```
