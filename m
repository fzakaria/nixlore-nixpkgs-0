From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Mon, 28 Jul 2025 00:32:15 +0000
Message-ID: <427615.r3059612266@nixpkgs.nixlore.dev>
In-Reply-To: <427615@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#pullrequestreview-3059612266
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two other things:

- The sed scripts have unclear license. Shipping it in Nixpkgs would amount to relicensing it to MIT. We should ask the AUR author about it.
- In general, a `fooPhase` needs `runPhase preFoo` at the start and `runPhase postFoo` at the end. This is a limitation in the current phase framework of Nixpkgs, but it is what it is.
