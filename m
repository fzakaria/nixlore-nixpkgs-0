From: "DunkelAmber" <DunkelAmber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimir-sleep: init at 2.0.0
Date: Wed, 02 Sep 2026 14:10:40 +0000
Message-ID: <559147.c5510891119@nixpkgs.nixlore.dev>
In-Reply-To: <559147@nixpkgs.nixlore.dev>
References: <559147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559147#issuecomment-5510891119
X-GitHub-Login: DunkelAmber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on nix-darwin (aarch64-darwin, macOS 26.6.2):
nix-shell -p mimir-sleep
mimir 5

Builds and plays sound correctly through the default output device.
