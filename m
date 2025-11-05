From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: shebang had space "#! /nix/store/..."
Date: Wed, 05 Nov 2025 11:25:52 +0000
Message-ID: <458775.c3490662873@nixpkgs.nixlore.dev>
In-Reply-To: <458775@nixpkgs.nixlore.dev>
References: <458775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458775#issuecomment-3490662873
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have any evidence at all that this might cause problems? [This page](https://www.in-ulm.de/~mascheck/various/shebang/#blankforbidden), last updated in 2021, claims otherwise. See also [this StackExchange question](https://unix.stackexchange.com/questions/276751/is-space-allowed-between-shebang-and-bin-bash).

If not I don't think this is worth the rebuilds.
