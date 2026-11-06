From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] botan3: 3.13.0 -> 3.14.1
Date: Fri, 06 Nov 2026 10:14:04 +0000
Message-ID: <583520.c6682463133@nixpkgs.nixlore.dev>
In-Reply-To: <583520@nixpkgs.nixlore.dev>
References: <583520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583520#issuecomment-6682463133
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For everyone interested: here's the case against deterministic signatures like all Botan versions before 3.14.0 did by default and I restored with my first patch.

https://eprint.iacr.org/2017/975.pdf

Basically, with a good enough RNG, its fine to switch to the new randomized default of Botan. Otherwise deterministic signatures also have their advantages.
