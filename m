From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Wed, 05 Aug 2026 15:40:12 +0000
Message-ID: <490985.c5193919995@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-5193919995
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that you don't want LLM assisted work on your PR.

To speak for me: I didn't open a "competing" PR to your work as it feels like an attack against you and if I would "steal" your work. This is the last thing I want. I'd really like to build and move this forward together :)

As to the fixes you want to tackle: You might want to check out the first 9 commits from my changes: https://github.com/RafaelKr/nixpkgs/compare/162b5d33ca93...c5f9c10686f393d4caa8f280c4e905e243fdc1d5
They're very small (+53, -31) and self-contained, every commit message mentions what's fixed :) Feel free to take them, even without any credit.

Still I would appreciate some feedback on my attrTag implementation, as I really like the option interface it provides.
The `nixos/modules/services/web-servers/traefik.md` describes it in a short form and `nixos/tests/traefik.nix` contains many usage examples. If some people like it and you, as the initial author, are fine with it, I might open an own PR.
