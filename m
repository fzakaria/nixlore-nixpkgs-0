From: "ikcii" <ikcii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Fri, 20 Feb 2026 20:33:02 +0000
Message-ID: <479368.c3937029016@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3937029016
X-GitHub-Login: ikcii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you auth inside of the launcher and this package would repackage the flatpak version without the binary being redistributed by the NixOS cache, and instead it's just instructions for end user's PC to do the job themselves, then it does not count as redistribution and seems like they don't have much against it from what I'm reading. I haven't read through this package's code yet but from what I'm aware this is an option if the package is marked as proprietary. Probably a good idea to patch in a pop-up for users stating that the nixpkgs package for the launcher is unofficial and Hytale devs won't help with issues caused by it, which could be disabled by hand or similar. The Bottles package does just that, tho I think the logic was written by the original devs rather than maintainers, can be disabled via an edit to the config though. They just don't want to have to provide support for alternate versions of installation and don't want 3rd parties to redistribute their software like they say here. The only real issue would arise if they push updates to the Flatpak of the launcher and don't allow for downloading the old versions, since then the hash wouldn't match anymore and people couldn't install the Nix package.
