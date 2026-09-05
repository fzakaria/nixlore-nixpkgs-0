From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haskellPackages: various cleanups in main.yaml
Date: Sat, 05 Sep 2026 19:50:01 +0000
Message-ID: <560252.c5554361754@nixpkgs.nixlore.dev>
In-Reply-To: <560252@nixpkgs.nixlore.dev>
References: <560252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560252#issuecomment-5554361754
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's unclear to me why this doesn't cause any changes in
> hackage-packages.nix, but it certainly doesn't have any effect - we have
> been building 0.2.5.0 before as well, and just fine.

hasql-notifications is part of Stackage now and constraints from Stackage take precedence (due to config ordering I think).
