From: "leander-hass" <leander-hass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: 1.129.1 fails to build on aarch64-darwin (ripgrep path moved to node_modules.asar.unpacked)
Date: Thu, 23 Jul 2026 21:49:16 +0000
Message-ID: <543690.c5063878794@nixpkgs.nixlore.dev>
In-Reply-To: <543690@nixpkgs.nixlore.dev>
References: <543690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543690#issuecomment-5063878794
X-GitHub-Login: leander-hass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im not sure, `darwin-version` gives me `26.11.d5bd9cd`. (I could not find the corresponsing commit on github using the short hash)
I am just running `nix flake update --flake ~/Config/nix` and `darwin-rebuild switch --flake ~/Config/nix#main` all the time, so I expect to get the latest verion (I am on nixpkgs unstable). Is there something I am missing? Thank you so much!
