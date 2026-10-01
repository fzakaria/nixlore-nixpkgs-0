From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers: add composable affiliation metadata ("functional identities")
Date: Thu, 01 Oct 2026 11:26:46 +0000
Message-ID: <568731.c5930361315@nixpkgs.nixlore.dev>
In-Reply-To: <568731@nixpkgs.nixlore.dev>
References: <568731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568731#issuecomment-5930361315
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A cheeky `{ self }:` at the top probably won't trigger a re-indentation, then the `lib.fix` logic could be moved out of the file (and perhaps into the shebang even).

Zooming out: I wonder whether nested maintainer variants is the way to go, or if we instead could flatten everything and accept duplicate maintainer entries with different hats. I.e. `lib.maintainer.pbsds-at-foo` instead of `lib.maintainers.pbsds.at.foo`.
