From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quadprogpp: rename from QuadProgpp
Date: Mon, 30 Mar 2026 12:02:55 +0000
Message-ID: <489663.c4154517620@nixpkgs.nixlore.dev>
In-Reply-To: <489663@nixpkgs.nixlore.dev>
References: <489663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489663#issuecomment-4154517620
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The rebuilds come from updating cabal2nix-unstable. `haskellPackages.xxhash-ffi` seems to be a regression here, everything else already fails on master (checked x86_64-linux only).

Noticed #489737 now, which would fix that but is only in staging, so far. So retargeted that way, will rebase again to resolve conflicts.
