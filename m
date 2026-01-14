From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.9.24 -> 0.9.25
Date: Wed, 14 Jan 2026 13:05:44 +0000
Message-ID: <479965.r3660642155@nixpkgs.nixlore.dev>
In-Reply-To: <479965@nixpkgs.nixlore.dev>
References: <479965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479965#pullrequestreview-3660642155
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

https://github.com/astral-sh/uv/releases/tag/0.9.25

It seems that this release does not change anything for nix(pkgs); a new alpha version of Python and a Tcl/Tk bump don't seem very important.

I think this is a good opportunity to establish a rule around these sorts of updates.
Personally I think we should skip these, as they cause rebuilds without net gain.
I say we put it to a vote? :) @GaetanLepage @Prince213
