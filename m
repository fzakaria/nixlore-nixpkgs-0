From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] extra-container: 0.14 -> 0.17, new maintainer, new repo
Date: Fri, 16 Oct 2026 12:01:22 +0000
Message-ID: <573790.rc4294430214@nixpkgs.nixlore.dev>
In-Reply-To: <573790.patch.4f3b45540412@nixpkgs.nixlore.dev>
References: <573790@nixpkgs.nixlore.dev> <573790.patch.4f3b45540412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573790#discussion_r4294430214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -283,6 +283,8 @@
>  - `swiftpm` is no longer wrapped to include Git to fetch dependencies.
>    Users with Git-based dependencies will need to add `git` to their dev shells or include it in their environment if they weren’t already.
>  
> +- `extra-container` v0.17 now enforces assertions and warnings, and is hosted at [new org/repo extra-container/extra-container](https://github.com/extra-container/extra-container). Full changes: [CHANGELOG](https://github.com/extra-container/extra-container/blob/main/CHANGELOG.md)

We would also here strip the v from the version number and mentioning that it moved to a new place is probably not necessary when the changelog is linked, too.
