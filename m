From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: server error after sending prompt
Date: Mon, 14 Sep 2026 15:15:15 +0000
Message-ID: <563241.c5666236150@nixpkgs.nixlore.dev>
In-Reply-To: <563241@nixpkgs.nixlore.dev>
References: <563241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563241#issuecomment-5666236150
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Maybe related to the transition from the stable channel to the production channel, see https://github.com/NixOS/nixpkgs/pull/558549. Can you confirm that?~~ Probably not related to that. I get the same error when preventing the DB transition with `NIXPKGS_OPENCODE_DISABLE_LEGACY_DB_WORKAROUND=1`.
