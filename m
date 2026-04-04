From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider replacing ofborg with builds in GitHub Actions?
Date: Sat, 04 Apr 2026 22:15:39 +0000
Message-ID: <506749.c4187834384@nixpkgs.nixlore.dev>
In-Reply-To: <506749@nixpkgs.nixlore.dev>
References: <506749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506749#issuecomment-4187834384
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have a strong opinion on this, but I want to point out one difference between ofborg and nixpkgs-review: nixpkgs-review currently [does not](https://github.com/Mic92/nixpkgs-review/issues/178) run NixOS tests.

I don't think this discussion is necessarily about replacing ofborg with nixpkgs-review.

They are slightly orthogonal, at least currently.

I believe nixpkgs-review was primarily meant as an example of something that users have _already_ been running via GitHub Actions; demonstrating that GHA is capable of building nix derivations, at least to a certain scale.
