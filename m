From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.135.3 -> 1.136.0
Date: Sat, 26 Jul 2025 07:28:39 +0000
Message-ID: <428248.c3121445410@nixpkgs.nixlore.dev>
In-Reply-To: <428248@nixpkgs.nixlore.dev>
References: <428248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428248#issuecomment-3121445410
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, is it possible to migrate from `pgvecto-rs` to `vectorchord`? This is currently blocking `postgresql_17`, which is the current default version on nixos-unstable, to be used with immich.

Context here: 
- https://github.com/NixOS/nixpkgs/pull/418962
- https://immich.app/docs/administration/postgres-standalone/#migrating-to-vectorchord
