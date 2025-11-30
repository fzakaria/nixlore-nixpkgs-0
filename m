From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosOptionsDoc: remove documentType arg
Date: Sun, 30 Nov 2025 19:10:34 +0000
Message-ID: <460247.rc2574578018@nixpkgs.nixlore.dev>
In-Reply-To: <460247.patch.296801341375@nixpkgs.nixlore.dev>
References: <460247@nixpkgs.nixlore.dev> <460247.patch.296801341375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460247#discussion_r2574578018
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -219,6 +219,8 @@
>  
>  - `miniflux` no longer uses the hstore PostgreSQL extension. Having the extension would prevent Miniflux from starting. In case you are managing your `miniflux` PostgreSQL database externally, disable the extension with `DROP EXTENSION IF EXISTS hstore;`.
>  
> +- `nixosOptionsDoc` argument `documentType` has been deprecated. It was a no-op and added no additional behavior.

This should move to the 26.05 release notes now.
