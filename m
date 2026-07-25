From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nginx.tests: migrate most to nspawn containers"
Date: Sat, 25 Jul 2026 19:03:21 +0000
Message-ID: <536256.c5080156763@nixpkgs.nixlore.dev>
In-Reply-To: <536256@nixpkgs.nixlore.dev>
References: <536256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536256#issuecomment-5080156763
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should absolutely limit hardening tests to a single test and migrate all other tests to container tests, if they have no special requirements that make that impossible.
