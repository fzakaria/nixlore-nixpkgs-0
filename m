From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Sat, 27 Jun 2026 00:52:20 +0000
Message-ID: <482695.c4814423921@nixpkgs.nixlore.dev>
In-Reply-To: <482695@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#issuecomment-4814423921
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > - Attribute `pkgs.pinnacle` is a new package with `__structuredAttrs` unset or set to `false`.
       >   Please enable `__structuredAttrs = true;` in pkgs/by-name/pi/pinnacle/package.nix.
       >  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)

Some CI stuff to address, first. Just need to add this property to derivation to satisfy some linting the CI does.
