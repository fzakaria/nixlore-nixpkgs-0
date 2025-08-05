From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/pinned: update
Date: Tue, 05 Aug 2025 18:16:13 +0000
Message-ID: <431124.c3156134129@nixpkgs.nixlore.dev>
In-Reply-To: <431124@nixpkgs.nixlore.dev>
References: <431124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431124#issuecomment-3156134129
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm slightly in favor of the current approach and not using flakes, but would not oppose a change if a PR was created\*. I won't work on it myself, though.

\* that only applies to loading the lock file directly via `builtins.fromJSON`, ofc - without that, I *am* opposed.
