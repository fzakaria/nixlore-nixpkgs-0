From: "swagtop" <swagtop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Thu, 15 Jan 2026 09:41:10 +0000
Message-ID: <479368.c3753795162@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3753795162
X-GitHub-Login: swagtop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i already contacted them yesterday and asked about the auto update problem, a proper icon url, a dependency documentation and for the future a standalone server binary, would be nice to have a nix option for the server sometime in the future. idk if i will get a response, until then i will try and the binary patch to disable auto update, but the progress i have right now is that this would then probably be offline only when not on the newest version

The icons and .desktop entry are provided with the flatpak. If you unpack the flatpak with ostree you get all of that. I've played around with it in a flake, and everything works really well. https://github.com/swagtop/hytale-flake
