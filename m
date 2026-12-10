From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyforeca: 0.4.0 -> 0.4.1
Date: Thu, 10 Dec 2026 13:32:11 +0000
Message-ID: <600210.c7587694334@nixpkgs.nixlore.dev>
In-Reply-To: <600210@nixpkgs.nixlore.dev>
References: <600210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600210#issuecomment-7587694334
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interestingly hydra builds 0.4.0 fine on darwin: https://hydra.nixos.org/build/354637929 Despite the diff being only documentation: [foreca-dev/pyforeca@v0.4.0...v0.4.1](https://github.com/foreca-dev/pyforeca/compare/v0.4.0...v0.4.1)

My bad, Hydra builds with the sandbox off for Darwin, and I've accidentally left that on in the `nixpkgs-review-gha` run.

I've triggered a new one right now, it should all come back green, thanks!
