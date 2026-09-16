From: "rrvsh" <rrvsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/librechat: set explicit database name in default MONGO_URI
Date: Wed, 16 Sep 2026 01:13:23 +0000
Message-ID: <563584.rc4021634079@nixpkgs.nixlore.dev>
In-Reply-To: <563584.rc4021611425@nixpkgs.nixlore.dev>
References: <563584@nixpkgs.nixlore.dev> <563584.rc4021611425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563584#discussion_r4021634079
X-GitHub-Login: rrvsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -219,71 +121,39 @@
> [...]
> +  database name (`LibreChat`) in the default `MONGO_URI`, instead of
> +  relying on MongoDB's implicit fallback to the `test` database. This
> +  means that on existing deployments, LibreChat will appear to have no
> +  users or conversations after upgrading, even though the data is still
> +  present in the `test` database. To migrate existing data to the new
> +  `LibreChat` database, run (inside the LibreChat container, if
> +  applicable):
> +

Please test out the commands yourself; use `nix run github:nixos/nixpkgs` for easier copying
