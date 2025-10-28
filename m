From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/team-list: add darwin-maintainers
Date: Tue, 28 Oct 2025 09:13:18 +0000
Message-ID: <456407.c3455357812@nixpkgs.nixlore.dev>
In-Reply-To: <456407@nixpkgs.nixlore.dev>
References: <456407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456407#issuecomment-3455357812
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah and now we run into the problem that `lib.teams` requires `lib.maintainer` entries, see CI:

> error: lib.teams: No maintainer entry for GitHub user @Et7f3 who's part of the `@NixOS/darwin-maintainers` team

There might be other users missing as well. They'll need to add themselves to `maintainer-list.nix`.
