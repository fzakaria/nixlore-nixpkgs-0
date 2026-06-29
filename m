From: "JoePricey" <JoePricey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nextcloud34 & package updates
Date: Mon, 29 Jun 2026 17:24:19 +0000
Message-ID: <536719.c4835239250@nixpkgs.nixlore.dev>
In-Reply-To: <536719@nixpkgs.nixlore.dev>
References: <536719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536719#issuecomment-4835239250
X-GitHub-Login: JoePricey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: https://github.com/NixOS/nixpkgs/pull/536719/changes/00d31a0f62493efd2e73819fd2fdbd7d9a708267 the changes get rid of the errors in CI, but I don't fully appreciate:
1. Whether this is definitely the right way to solve the problem.
2. That the way I have set these options also applies to nextcloud32 & nextcloud33, not just nextcloud34, which may not be desired?

Reading around the options I _think_ it's fine? (e.g. no use of `passAsFile`) Beyond ci & tests, I've built locally and clicked around, all seems fine?
