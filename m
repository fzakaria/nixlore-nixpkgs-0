From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpnote: 1.25.12 -> 1.25.13
Date: Mon, 28 Jul 2025 14:54:37 +0000
Message-ID: <427982.r3063197075@nixpkgs.nixlore.dev>
In-Reply-To: <427982@nixpkgs.nixlore.dev>
References: <427982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427982#pullrequestreview-3063197075
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either fix the darwin build, or add
```nix
badPlatforms = [
  # objc/notify.h:1:9: fatal error: could not build module 'Cocoa'
  lib.systems.inspect.patterns.isDarwin
];
```
