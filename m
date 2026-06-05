From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: reenable Hydra build
Date: Fri, 05 Jun 2026 01:06:09 +0000
Message-ID: <528135.c4627260416@nixpkgs.nixlore.dev>
In-Reply-To: <528135@nixpkgs.nixlore.dev>
References: <528135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528135#issuecomment-4627260416
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@midischwarz12 I believe such a PR would actually need to be for [nix-index](https://github.com/nix-community/nix-index), not comma itself. See also nix-community/comma#63 and nix-community/comma#94 which are closed issues about unfree packages not being found by comma.

How would you implement nix-index without using the cache from Hydra, though?
