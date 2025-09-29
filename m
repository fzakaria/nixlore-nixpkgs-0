From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apx: fails to start, "One or more core components are not available."
Date: Mon, 29 Sep 2025 20:58:11 +0000
Message-ID: <445912.c3349032207@nixpkgs.nixlore.dev>
In-Reply-To: <445912@nixpkgs.nixlore.dev>
References: <445912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445912#issuecomment-3349032207
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They need to be in `/etc` or wherever apx looks for them.
If in `/etc` then use `environment.etc` if on NixOS or manually on other distros.

Generally just `nix-shell -p`'ing a package is not going to work with anything that needs config.
