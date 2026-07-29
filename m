From: "flupke" <flupke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moon: 2.3.2 -> 2.4.6
Date: Wed, 29 Jul 2026 13:35:04 +0000
Message-ID: <512794.rc3674748960@nixpkgs.nixlore.dev>
In-Reply-To: <512794.rc3520373347@nixpkgs.nixlore.dev>
References: <512794@nixpkgs.nixlore.dev> <512794.rc3520373347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512794#discussion_r3674748960
X-GitHub-Login: flupke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -147,6 +147,8 @@
>  
>  - `lima` has been updated from `1.x` to `2.x`. This major update includes several breaking changes, such as `/tmp/lima` no longer being mounted by default.
>  
> +- `moon` has been updated to `2.x` and needs manual migration. See the [migration guide](https://moonrepo.dev/docs/migrate/2.0) for instructions.

- Moved the Moon 2.x migration note from the released 26.05 notes to the 26.11 notes
- Updated Moon to 2.4.6
- Rebased on current master
