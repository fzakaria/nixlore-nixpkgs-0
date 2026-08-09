From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {pkgs,nixos}/README: document commit convention for drop
Date: Sun, 09 Aug 2026 13:25:25 +0000
Message-ID: <532485.c5231751995@nixpkgs.nixlore.dev>
In-Reply-To: <532485@nixpkgs.nixlore.dev>
References: <532485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532485#issuecomment-5231751995
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's nice to add examples, but I don't see the need to prefer one over the other when both alternatives are just as specific. It's not like we parse removal commit titles with tooling.

_Renames_ on the other hand are a source of ambiguity: should we prefer `old: rename to new` or `new: rename from old`. The former reads right to left, while the latter correctly triggers ofborg
