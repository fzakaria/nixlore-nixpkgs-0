From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: remove myself as maintainer from reflex-frp and obsidian packages
Date: Thu, 08 Jan 2026 08:37:26 +0000
Message-ID: <477850.c3722802034@nixpkgs.nixlore.dev>
In-Reply-To: <477850@nixpkgs.nixlore.dev>
References: <477850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477850#issuecomment-3722802034
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably didn't run the script from within a `nix-shell`, where `treefmt` was available. Thus, you ended up with an unformatted result - also see the *huge* diff you have in the PR now. The script probably errored, when trying to call treefmt instead of succeeding.
