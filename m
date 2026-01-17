From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: Fix support for SQLite (#266761)
Date: Sat, 17 Jan 2026 02:57:42 +0000
Message-ID: <480468.rc2700574944@nixpkgs.nixlore.dev>
In-Reply-To: <480468.patch.e034c48ed000@nixpkgs.nixlore.dev>
References: <480468@nixpkgs.nixlore.dev> <480468.patch.e034c48ed000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480468#discussion_r2700574944
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix

These two still lack the `Used only if database type is not SQLite.` disclaimer, adding a warning if any of the options are defined when `type == "sqlite"` would be nice too.
