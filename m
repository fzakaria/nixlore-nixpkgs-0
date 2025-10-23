From: "hackeryarn" <hackeryarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.darker: init at 3.0.0
Date: Thu, 23 Oct 2025 15:07:26 +0000
Message-ID: <454728.rc2455512533@nixpkgs.nixlore.dev>
In-Reply-To: <454728.rc2455475342@nixpkgs.nixlore.dev>
References: <454728@nixpkgs.nixlore.dev> <454728.rc2455475342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454728#discussion_r2455512533
X-GitHub-Login: hackeryarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/darkgraylib/default.nix b/pkgs/development/python-modules/darkgraylib/default.nix

Just curious, why is `fetchFromGitHub` preferred? The manual and a lot of other packages use `fetchPypi`. Also, packages uploaded to pypi need signing, so it seems like the more secure option.
