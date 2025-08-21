From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] treewide: drop Qt5 versions of Plasma, Gear, Deepin, Maui, friends
Date: Thu, 21 Aug 2025 20:49:42 +0000
Message-ID: <430298.c3212031540@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298#issuecomment-3212031540
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900  Hi!

Is it OK?

```
       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'kwayland-integration' missing
       at /nix/store/40hpjqbfyc4ghg1cql4m5gplnj83xy0b-source/nixos/modules/services/desktop-managers/plasma6.nix:186:9:
          185|         plasma-integration.qt5
          186|         pkgs.plasma5Packages.kwayland-integration
             |         ^
          187|         (
Traceback (most recent call last):
```
