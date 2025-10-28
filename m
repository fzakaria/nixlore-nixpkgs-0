From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Nixpkgs GitHub teams should match `lib.teams`
Date: Tue, 28 Oct 2025 16:28:01 +0000
Message-ID: <456365.c3457389963@nixpkgs.nixlore.dev>
In-Reply-To: <456365@nixpkgs.nixlore.dev>
References: <456365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456365#issuecomment-3457389963
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `@NixOS/darwin-maintainers` and `@NixOS/darwin-core`, the divergence in naming is intentional, and it doesn’t make sense for `@NixOS/darwin-maintainers` to have a `lib.teams` entry. It’s a large team of people to be pinged for help with Darwin‐specific packaging/testing issues on GitHub, but it doesn’t make sense to treat as a coherent team that takes collective maintainership responsibility for packages – that would be `@NixOS/darwin-core`, which is `lib.teams.darwin`, i.e. “the Darwin team”. See https://github.com/NixOS/nixpkgs/pull/348183 for background.

Renaming `@NixOS/darwin-core` to `@NixOS/darwin` may make sense. Renaming `@NixOS/darwin-maintainers` to be more clear may also be a good idea, but at the time I gave up on figuring out a more helpful name :)
