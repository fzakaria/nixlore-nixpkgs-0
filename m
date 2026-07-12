From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.autobean: init at 0.2.3
Date: Sun, 12 Jul 2026 22:20:37 +0000
Message-ID: <540917.c4953000192@nixpkgs.nixlore.dev>
In-Reply-To: <540917@nixpkgs.nixlore.dev>
References: <540917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540917#issuecomment-4953000192
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you setup the [auto-update script](https://github.com/NixOS/nixpkgs/tree/master/pkgs#automatic-package-updates)?

```nix
passthru.updateScript = nix-update-script { ... }
```

See other modules in `pkgs/development/python-modules/`  using it if you aren't familiar with it (just search for `passthru.updateScript = nix-update-script`)
