From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlite-utils: 3.39 -> 4.0
Date: Sat, 11 Jul 2026 07:05:19 +0000
Message-ID: <540546.c4943359109@nixpkgs.nixlore.dev>
In-Reply-To: <540546@nixpkgs.nixlore.dev>
References: <540546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540546#issuecomment-4943359109
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to do more thorough log inspection but it seems the root couse of failure is
- frictionless (which is fixed by #540518)
- sqlite-migrate

and hydra successfully builds sqlite-migrate before this PR.
