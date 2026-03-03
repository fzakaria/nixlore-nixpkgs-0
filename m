From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Tue, 03 Mar 2026 18:24:30 +0000
Message-ID: <495303.c3992817266@nixpkgs.nixlore.dev>
In-Reply-To: <495303@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#issuecomment-3992817266
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

right now this looks like a secret-only version of the earlier PRs with the (module system type based) secrets contract logic inlined.
that inlined secret logic currently looks duplicated, so i added a comment on deduplicating this - but this is looking kinda clean already i think.

otherwise i mostly still see questions from before:

- [x] the [impact of distributed set-ups on contract design](https://github.com/ibizaman/selfhostblocks/issues/541), if any - answered by #506343
- [x] [`LoadCredential`](https://github.com/NixOS/nixpkgs/pull/485453#issuecomment-3862136410)
- [x] [questions around secret generation](https://github.com/ibizaman/selfhostblocks/issues/467) - answered by https://github.com/KiaraGrouwstra/nixpkgs/compare/contracts-automated...contracts-new-types

i gotta say i would regard secrets as maybe not the easiest topic out there in that sense.

code right now looks not too bad tho i think, (as far as i can tell fixable) duplication aside.
