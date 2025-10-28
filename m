From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Nixpkgs GitHub teams should match `lib.teams`
Date: Tue, 28 Oct 2025 09:38:36 +0000
Message-ID: <456365.c3455487504@nixpkgs.nixlore.dev>
In-Reply-To: <456365@nixpkgs.nixlore.dev>
References: <456365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456365#issuecomment-3455487504
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The nixpkgs-merge-bot team does not have a [..] team-list entry on purpose

If we don't want to sync some team with `lib.teams`, it needs to be added to the list of sync-excluded teams: https://github.com/NixOS/nixpkgs/blob/2b21a29218c07513ea7f29044a15e15a3fdf1d61/ci/github-script/get-teams.js#L1-L5

I'll uncheck that box again until we have that.
