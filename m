From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{calysto-scheme,yasi}: drop
Date: Sat, 31 Jan 2026 19:45:09 +0000
Message-ID: <483801.c3829189285@nixpkgs.nixlore.dev>
In-Reply-To: <483801@nixpkgs.nixlore.dev>
References: <483801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483801#issuecomment-3829189285
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A handful of packages depend on it.

Isn't that only calysto-scheme?

Looking at [upstream](https://github.com/Calysto/calysto_scheme) (no activity since May 2023), the fact that both packages are unmaintained, and calysto-scheme being a leaf package, I'd say we can probably drop both.
