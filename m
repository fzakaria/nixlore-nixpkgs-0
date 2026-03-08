From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.steampy: init at 1.2.1
Date: Sun, 08 Mar 2026 11:17:45 +0000
Message-ID: <490823.c4018866725@nixpkgs.nixlore.dev>
In-Reply-To: <490823@nixpkgs.nixlore.dev>
References: <490823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490823#issuecomment-4018866725
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You forgot to import your package in `pkgs/top-level/python-packages.nix`.

More generally, please check that the package builds fine before pushing ;)
