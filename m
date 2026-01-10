From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {xf86-video-{savage,siliconmotion,trident,vmware,voodoo,openchrome},xkeyboard-config_custom}: refactor, move to pkgs/by-name & rename from xorg namespace
Date: Sat, 10 Jan 2026 20:22:57 +0000
Message-ID: <478783.c3733466179@nixpkgs.nixlore.dev>
In-Reply-To: <478783@nixpkgs.nixlore.dev>
References: <478783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478783#issuecomment-3733466179
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ayy this works
still in `pkgs/by-name`, but called by `all-packages.nix` from the directory of xkeyboard-config
not sure if this is 100% according to rfc 140 rules, but nixpkgs-vet is not complaining :)
