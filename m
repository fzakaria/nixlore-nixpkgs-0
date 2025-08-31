From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy: fix cross linting
Date: Sun, 31 Aug 2025 18:11:12 +0000
Message-ID: <434028.c3240315058@nixpkgs.nixlore.dev>
In-Reply-To: <434028@nixpkgs.nixlore.dev>
References: <434028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434028#issuecomment-3240315058
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clippy maintainer here who got assigned the PR on the Clippy side (and NixOS user as well). 

Doesn't the `--set-default SYSROOT …` work? It looks like this would be the best solution (as it would be overriden both by a user provided `SYSROOT` and a `--sysroot` since env. variable can be overriden by command line arg).
