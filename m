From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarification request: use of project maturity/popularity as package rejection criteria
Date: Sat, 27 Dec 2025 23:15:11 +0000
Message-ID: <474647.c3694287706@nixpkgs.nixlore.dev>
In-Reply-To: <474647@nixpkgs.nixlore.dev>
References: <474647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474647#issuecomment-3694287706
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes maturity and popularity are obvious grounds for inclusion. we cannot package everything on this planet, since this would break hydra build times and space requirements of the cache. The people that closed those PRs are trusted spokespeople of the nixpkgs repo, so escalating won't change anything here. You can create a flake.nix in your repo so interested parties are able to run it directly and if it reached enough interest in our community it can be included later.
