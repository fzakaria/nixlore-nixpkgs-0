From: "emilyyf" <emilyyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: Steam fails to launch
Date: Sun, 27 Jul 2025 22:52:07 +0000
Message-ID: <428938.c3124773815@nixpkgs.nixlore.dev>
In-Reply-To: <428938@nixpkgs.nixlore.dev>
References: <428938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428938#issuecomment-3124773815
X-GitHub-Login: emilyyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the steam package input branch from `nixos-unstable-small` to `nixos-25.05` fixed the problem, as I don't even remember why I was using `nixos-unstable-small`, I will just keep using the stable branch.
