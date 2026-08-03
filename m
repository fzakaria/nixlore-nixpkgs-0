From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bintools-wrapper changes cause massive build time regressions
Date: Mon, 03 Aug 2026 21:09:34 +0000
Message-ID: <545973.c5171742476@nixpkgs.nixlore.dev>
In-Reply-To: <545973@nixpkgs.nixlore.dev>
References: <545973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545973#issuecomment-5171742476
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the problem we have is not so much sandbox builds as builds in devshells. check out https://git.lix.systems/lix-project/lix.git, run `nix develop`, and in that shell run `just setup`. it should complete within a few seconds, but on our machine it takes over two minutes
