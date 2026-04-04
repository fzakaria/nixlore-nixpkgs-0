From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: 3.14.3 -> 4.0.1
Date: Sat, 04 Apr 2026 06:18:55 +0000
Message-ID: <505081.c4186525540@nixpkgs.nixlore.dev>
In-Reply-To: <505081@nixpkgs.nixlore.dev>
References: <505081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505081#issuecomment-4186525540
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs changelog entry:

> Action required for per-user Bayes with Redis sharding: Jump Hash has been replaced with Ring Hash (Ketama). Run rspamadm statistics_dump migrate after upgrading or accept temporary accuracy loss as data is re-learned. Single Redis server setups are not affected.

https://github.com/rspamd/rspamd/releases/tag/4.0.0
