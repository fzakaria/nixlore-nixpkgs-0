From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calamares-nixos-extensions: fetch assets externally and optimize usage
Date: Mon, 12 Oct 2026 22:33:15 +0000
Message-ID: <570583.c6133883614@nixpkgs.nixlore.dev>
In-Reply-To: <570583@nixpkgs.nixlore.dev>
References: <570583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570583#issuecomment-6133883614
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some tinkering previously to make sure the NixOS logo in the left of the installer (`productLogo`) displays correctly.
Suggested command line for testing:
```shell
$ nix build -f nixos/default.nix config.system.build.vm -I nixos-config=nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix
```
