From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-26.05] calamares-nixos-extensions: clean up config generation
Date: Fri, 14 Aug 2026 21:57:15 +0000
Message-ID: <552667.r4941482389@nixpkgs.nixlore.dev>
In-Reply-To: <552667@nixpkgs.nixlore.dev>
References: <552667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552667#pullrequestreview-4941482389
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release (existing installations should not be impacted anyway)
- Verified that the full installation process via the GNOME ISO works on `x86_64-linux` (see the command below for how to build the ISO)
- Verified that GNOME auto-login still works on `x86_64-linux`

```
nix-build -A config.system.build.isoImage -I nixos-config=nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-gnome.nix nixos/default.nix
```

Reviewed-by: thunze <thunze@users.noreply.github.com>
