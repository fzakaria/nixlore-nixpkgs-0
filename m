From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moon: 2.3.2 -> 2.4.6
Date: Fri, 03 Jul 2026 14:09:38 +0000
Message-ID: <512794.rc3520373347@nixpkgs.nixlore.dev>
In-Reply-To: <512794@nixpkgs.nixlore.dev>
References: <512794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512794#discussion_r3520373347
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -147,6 +147,8 @@
>  
>  - `lima` has been updated from `1.x` to `2.x`. This major update includes several breaking changes, such as `/tmp/lima` no longer being mounted by default.
>  
> +- `moon` has been updated to `2.x` and needs manual migration. See the [migration guide](https://moonrepo.dev/docs/migrate/2.0) for instructions.

This should go in rl-2611, 26.05 was released without this change.
