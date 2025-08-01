From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: move to by-name
Date: Fri, 01 Aug 2025 09:35:24 +0000
Message-ID: <430039.c3143900966@nixpkgs.nixlore.dev>
In-Reply-To: <430039@nixpkgs.nixlore.dev>
References: <430039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430039#issuecomment-3143900966
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without reading all the PR's contents, I must say I don't like the idea of `mpd.small` variants.. There are no likewise attributes in Nixpkgs (to the best of my knowledge), and I strongly suspect there are currently unknown consequences to this.

So please keep these attributes. You should be able to do it while still using pkgs/by-name - using simple overrides in `by-name/mp/mpd-small/package.nix`.
