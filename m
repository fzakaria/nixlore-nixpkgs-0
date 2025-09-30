From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: First-class GitHub team support for review requests
Date: Tue, 30 Sep 2025 17:26:37 +0000
Message-ID: <447514.c3353159709@nixpkgs.nixlore.dev>
In-Reply-To: <447514@nixpkgs.nixlore.dev>
References: <447514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3353159709
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see what you meant now: Having `lib.teams` without a GitHub team (this would be `githubTeams = [ ]`). This avoids the question of whether companies should be allowed to have GitHub teams, but also wouldn't work for my use case.

Glad this was brought up though, allowing company-associated teams (in [whichever form](https://github.com/NixOS/nixpkgs/issues/447514#issuecomment-3352989347)) should definitely need approval by the SC, because it's more visible than just `lib.teams`.
