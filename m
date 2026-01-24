From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kdePackages: Plasma 6.5.5 -> 6.6
Date: Sat, 24 Jan 2026 20:59:42 +0000
Message-ID: <479797.c3795504944@nixpkgs.nixlore.dev>
In-Reply-To: <479797@nixpkgs.nixlore.dev>
References: <479797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479797#issuecomment-3795504944
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `Greeter.PreselectedSession`.

Shouldn't by default that setting listen to `services.displayManager.defaultSession`? Like in [nixos/modules/services/display-managers/sddm.nix:62](https://github.com/NixOS/nixpkgs/blob/95f64367b0371ab39ec54d25ba95a2a5f1fa326a/nixos/modules/services/display-managers/sddm.nix#L62-L64)? Just asking, I am definitely no expert here.
