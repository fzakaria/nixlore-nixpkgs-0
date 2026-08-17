From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kanjize: init at 1.6.1
Date: Mon, 17 Aug 2026 10:51:15 +0000
Message-ID: <543902.r4950737036@nixpkgs.nixlore.dev>
In-Reply-To: <543902@nixpkgs.nixlore.dev>
References: <543902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543902#pullrequestreview-4950737036
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is pretty good for a first contribution. As a tip, if you didn't know, you can use [`nix-init`](https://github.com/nix-community/nix-init) with [certain builders](https://github.com/nix-community/nix-init#supported-builders) to automatically detect and generate a derivation scaffold. In the case of Python, it's particularly useful in determining which dependencies to use.
