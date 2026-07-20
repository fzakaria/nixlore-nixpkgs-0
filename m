From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.maubot: migrate to pyproject
Date: Mon, 20 Jul 2026 22:37:29 +0000
Message-ID: <528120.r4739477279@nixpkgs.nixlore.dev>
In-Reply-To: <528120@nixpkgs.nixlore.dev>
References: <528120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528120#pullrequestreview-4739477279
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither overriding the package set nor versioned attributes in `dependencies` are allowed in python3Packages.
Anyway, maubot was moved to the top-level (where `overrideScope` can be used) in https://github.com/NixOS/nixpkgs/pull/541202.
