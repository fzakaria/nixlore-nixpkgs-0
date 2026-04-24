From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Fri, 24 Apr 2026 10:11:11 +0000
Message-ID: <479368.c4312383531@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-4312383531
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry if I come across as unconstructive or negative or whatever, but why would we even want a package for hytale in nixpkgs?

- Hypixel insists on the flatpak (IIRC they don't even allow playing the linux version in any other way)
- The package has to be broken (either due to impurities or hash mismatches) by the nature of the distribution of the software
- We don't go around packaging every unfree steam game out there (except balatro that I know of, but they rely on `nix-store --add-fixed`, and the only reason it's viable is because it's love2d)

Yes, we do package minecraft servers, but their distribution model actually allows packaging (pinned) versions. So as long as hytale isn't doing that, why bother?
