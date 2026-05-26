From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Navidrome: music folder requres admin / sudo to write into
Date: Tue, 26 May 2026 22:06:00 +0000
Message-ID: <518944.c4549426677@nixpkgs.nixlore.dev>
In-Reply-To: <518944@nixpkgs.nixlore.dev>
References: <518944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518944#issuecomment-4549426677
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MoltenMonster makes sense in conjunction with [BindPaths](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/audio/navidrome.nix#L183-L186). Tough case to generalize as not everyone would be hosting their navidrome library from their home dir. Glad you found a solution.
