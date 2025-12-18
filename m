From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add freeformType to ensureClauses option
Date: Thu, 18 Dec 2025 07:03:17 +0000
Message-ID: <467286.c3668690772@nixpkgs.nixlore.dev>
In-Reply-To: <467286@nixpkgs.nixlore.dev>
References: <467286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467286#issuecomment-3668690772
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you like to elaborate on what you recommend? I made this PR mostly because I was missing the ability to preconfigure a password. I saw the ensureClauses and it resembled the way I've seen that done many times in production. I decided to generalize the approach and make a PR upstream.

I am by no means a PostgreSQL guru, so I am happy to learn. I'd like to avoid adding technical debt or contributing to bad patterns.
