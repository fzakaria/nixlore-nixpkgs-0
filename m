From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim/wrapper: move python3Env and rubyEnv from derivation attrs to passthru
Date: Thu, 18 Jun 2026 12:16:48 +0000
Message-ID: <532737.c4741839550@nixpkgs.nixlore.dev>
In-Reply-To: <532737@nixpkgs.nixlore.dev>
References: <532737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532737#issuecomment-4741839550
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this true ? `nix path-info --recursive --size --closure-size --human-readable .#neovim | grep python` returns nothing even on master . Also this might break users relying on this to retreive the python provider (which can be useful).
With structured attrs on, I believe this might be lazily evaluated ?
