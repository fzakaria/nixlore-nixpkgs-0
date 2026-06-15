From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] fetchFromGitProvider: init from fetchFromGitHub's implementation
Date: Mon, 15 Jun 2026 21:36:17 +0000
Message-ID: <531707.c4712651066@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707#issuecomment-4712651066
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Performance wise, this looks like a 1-2% regression on all stats. Of course I'd _like_ to avoid that - but I think the nature of an abstraction like this is a performance loss. I might try to claw back some wins on future PRs, but I don't have anything to change for this PR.
