From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: add `mikatammi` AND add mikatammi as a maintainer to botan-bindings and botan-low
Date: Fri, 12 Sep 2025 15:36:10 +0000
Message-ID: <442357.c3285757747@nixpkgs.nixlore.dev>
In-Reply-To: <442357@nixpkgs.nixlore.dev>
References: <442357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442357#issuecomment-3285757747
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, just noticed your commit messages for the two packages need a `haskellPackages.` prefix - these packages are not top-level. Could you please add that?
