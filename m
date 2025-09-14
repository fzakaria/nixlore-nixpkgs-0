From: "benjumanji" <benjumanji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: Allow specialArgs to be passed
Date: Sun, 14 Sep 2025 13:04:49 +0000
Message-ID: <442886.c3289529578@nixpkgs.nixlore.dev>
In-Reply-To: <442886@nixpkgs.nixlore.dev>
References: <442886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442886#issuecomment-3289529578
X-GitHub-Login: benjumanji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, this about people that aren't using flakes :)

EDIT: to make this abundantly clear, the function being patched is not used by flakes. Flakes use flake.nix, and the `lib.nixosSystem` function mentioned in the cover letter. The whole point is to expose the same opportunities outside of flakes as within.

EDIT2: edited title to make even more explicit.
