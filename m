From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gram: Add gram-extensions output
Date: Mon, 31 Aug 2026 09:50:21 +0000
Message-ID: <558314.c5476653945@nixpkgs.nixlore.dev>
In-Reply-To: <558314@nixpkgs.nixlore.dev>
References: <558314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558314#issuecomment-5476653945
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm generally fine with adding this to the package, but preferably in a separate output and behind a flag (that is enabled by default), like remote server currently is done.
Then it can also just sit in `bin`, no need for libexec.

I'm myself building extensions without the gram-extension helper, which works fine: https://codeberg.org/niklaskorz/nix-gram-extensions

Unfortunately, this too is not ready for upstreaming at the moment as it's waiting for the addition of wasip2 to nixpkgs 😄
