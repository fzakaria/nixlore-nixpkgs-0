From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] jsduck: drop
Date: Thu, 04 Dec 2025 22:05:13 +0000
Message-ID: <467742.c3614507175@nixpkgs.nixlore.dev>
In-Reply-To: <467742@nixpkgs.nixlore.dev>
References: <467742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467742#issuecomment-3614507175
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From original PR:

> Broken since at least https://github.com/NixOS/nixpkgs/commit/13438d9a3fabc4d9d499b584d9c32f5d4aee4bed (i.e. for the entire life of 25.05). And unmaintained upstream for 7 years.
  Link to upstream: https://github.com/senchalabs/jsduck
  Marking for backport to 25.11: since it has been broken for all of 25.11, removing it doesn't break anyone further.
