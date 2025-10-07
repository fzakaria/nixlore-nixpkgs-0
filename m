From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libxml2: 2.14.6 -> 2.15.0
Date: Tue, 07 Oct 2025 09:39:20 +0000
Message-ID: <444599.c3376020863@nixpkgs.nixlore.dev>
In-Reply-To: <444599@nixpkgs.nixlore.dev>
References: <444599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444599#issuecomment-3376020863
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned by @wolfgangwalther, there's a regression in 2.15.0 (affecting PostgreSQL) which is described here: https://www.postgresql.org/message-id/flat/0756AC61-FBA3-46E2-B3C2-19B58B65EBDC%40yesql.se#9dcf38aa46f38a215648f75bd471567b

Both upstreams already have unreleased fixes:

- https://gitlab.gnome.org/GNOME/libxml2/-/commit/da45a190f718e8e2f0e3d2a6325ffa23abc8b90c
- https://github.com/postgres/postgres/commit/a48d1ef58652229521ba4b5070e19f857608b22e
