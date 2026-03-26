From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11: Legacy 580 drivers not available
Date: Thu, 26 Mar 2026 17:00:08 +0000
Message-ID: <503740.c4136632324@nixpkgs.nixlore.dev>
In-Reply-To: <503740@nixpkgs.nixlore.dev>
References: <503740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503740#issuecomment-4136632324
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NIXPKGS_ALLOW_UNFREE=1 nix run --impure nixpkgs/master#linuxPackages_latest.nvidiaPackages.legacy_580 -L

works on my machine; as mentioned above this change isn't yet in the unstable channel.
