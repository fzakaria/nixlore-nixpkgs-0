From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-next-25.11] python3Packages.exceptiongroup: fix build on staging
Date: Sat, 14 Feb 2026 09:23:20 +0000
Message-ID: <490309.c3901557089@nixpkgs.nixlore.dev>
In-Reply-To: <490309@nixpkgs.nixlore.dev>
References: <490309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490309#issuecomment-3901557089
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Builds on Python 3.12 and 3.13
- Python 3.14+ will need a backport of https://github.com/NixOS/nixpkgs/commit/2cfaed45cfcc8c5c9fc243a2308c060e6efdfb0c
- Can't check 3.15 right now because flit-core doesn't build
