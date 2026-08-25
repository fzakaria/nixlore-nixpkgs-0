From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-unrar: fix build error
Date: Tue, 25 Aug 2026 22:48:46 +0000
Message-ID: <556246.c5417925965@nixpkgs.nixlore.dev>
In-Reply-To: <556246@nixpkgs.nixlore.dev>
References: <556246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556246#issuecomment-5417925965
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you would just disambiguate them via `pkgs.unrar` vs `pkgs.python3Packages.unrar`. Or you might be using a python env, so it would be `pkgs.python.withPackages (p: [ p.unrar ])`
