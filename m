From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.lerobot: unbreak tests on darwin
Date: Sun, 21 Jun 2026 14:30:31 +0000
Message-ID: <533703.rc3448572387@nixpkgs.nixlore.dev>
In-Reply-To: <533703.rc3447594992@nixpkgs.nixlore.dev>
References: <533703@nixpkgs.nixlore.dev> <533703.rc3447594992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533703#discussion_r3448572387
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lerobot/default.nix b/pkgs/development/python-modules/lerobot/default.nix

You probably have sandbox disabled.
