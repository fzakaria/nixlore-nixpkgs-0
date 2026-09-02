From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] calamares-nixos-extensions: remove redundant wireplumber default
Date: Wed, 02 Sep 2026 17:28:05 +0000
Message-ID: <559035.r5092959724@nixpkgs.nixlore.dev>
In-Reply-To: <559035@nixpkgs.nixlore.dev>
References: <559035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559035#pullrequestreview-5092959724
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release (existing installations should not be impacted anyway)
- Verified that the full installation process via the GNOME ISO works on `x86_64-linux` (see the command below for how to build the ISO)

```
nix-build -A config.system.build.isoImage -I nixos-config=nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-gnome.nix nixos/default.nix
```

Reviewed-by: thunze <thunze@users.noreply.github.com>
