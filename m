From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: drop
Date: Mon, 16 Mar 2026 12:04:37 +0000
Message-ID: <499706.rc2939940697@nixpkgs.nixlore.dev>
In-Reply-To: <499706@nixpkgs.nixlore.dev>
References: <499706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499706#discussion_r2939940697
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -213,6 +207,8 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
>    - SQLite paths are now relative to `service.rootpath` unless absolute. Startup now validates file
>      storage and OAuth providers.
> 
> +- `duckstation` package has been removed, as it was requested by upstream and build source were changed to be incompatible with NixOS.

Ah this is the wrong release notes file, package changes go into `doc/release-notes/rl-2605.section.md`
