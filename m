From: "JPyke3" <JPyke3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Tue, 13 Jan 2026 22:10:51 +0000
Message-ID: <479368.c3746787785@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3746787785
X-GitHub-Login: JPyke3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW - I was a bit too worried about the package auto-breaking with updates and I am just not keen on flatpaks, so I setup a (Admittedly AI Generated) flake which will just check the hash and update the flake every hour via GH actions. Good stop-gap until the nixpkgs version is sorted whilst the hype is high for game release. https://github.com/JPyke3/hytale-launcher-nix/tree/main

I ended up also going the `buildFHSEnv` route as well.
