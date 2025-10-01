From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: First-class GitHub team support for review requests
Date: Wed, 01 Oct 2025 03:59:46 +0000
Message-ID: <447514.c3354637226@nixpkgs.nixlore.dev>
In-Reply-To: <447514@nixpkgs.nixlore.dev>
References: <447514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3354637226
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh I see what you meant now: Having `lib.teams` without a GitHub team (this would be `githubTeams = [ ]`). This avoids the question of whether companies should be allowed to have GitHub teams, but also wouldn't work for my use case.
> 
> Glad this was brought up though, allowing company-associated teams (in [whichever form](https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3352989347)) should definitely need approval by the SC, because it's more visible than just `lib.teams`.

So if we were to use `githubTeams = [ ]` to create each of the teams to create an sync up the teams, wouldn't a treewide pr be required? Because you have weird cases with `darwin-maintainers` and then `darwin-core`.
