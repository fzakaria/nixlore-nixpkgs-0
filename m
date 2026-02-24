From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-25.11] actual-server: 25.11.0 -> 26.2.1
Date: Tue, 24 Feb 2026 18:05:25 +0000
Message-ID: <493729.c3953823530@nixpkgs.nixlore.dev>
In-Reply-To: <493729@nixpkgs.nixlore.dev>
References: <493729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493729#issuecomment-3953823530
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's some quite ridiculous behavior here on a trailing newline. First treefmt complained, so I removed it, now the package won't build. Really, this is dumb:
```
┃        > Validating consistency between /build/actualbudget-actual-source/yarn.lock and /nix/store/rffbz7rh6z2s271mppriwn…
┃        > Validating consistency of missing-hashes.json
┃        > 134c134
┃        > < }
┃        > ---
┃        > > }
┃        > \ No newline at end of file
```
