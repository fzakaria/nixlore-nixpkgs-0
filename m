From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xwaylandvideobridge: Removed from plasma6?
Date: Sat, 25 Oct 2025 13:11:37 +0000
Message-ID: <455529.c3446688604@nixpkgs.nixlore.dev>
In-Reply-To: <455529@nixpkgs.nixlore.dev>
References: <455529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455529#issuecomment-3446688604
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dropped in https://github.com/NixOS/nixpkgs/commit/1d584e3a90dc2154eba1edbd57e1dfc754e31697, tho you can still copy the package definition and put it where you need it

still, the way this package is dropped is a bit more aggressive than the standard practice i've seen (an entry is added to `pkgs/top-level/aliases.nix` or package set's alias or top-level file)

cc @K900
