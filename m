From: "GwendalBeaumont" <GwendalBeaumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel 6.12: Recent regression screen freezes
Date: Wed, 17 Sep 2025 14:18:58 +0000
Message-ID: <441192.c3303240991@nixpkgs.nixlore.dev>
In-Reply-To: <441192@nixpkgs.nixlore.dev>
References: <441192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441192#issuecomment-3303240991
X-GitHub-Login: GwendalBeaumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, same here.

The freezes happen only when I play DRM content in Firefox (on Spotify). At some point Firefox will just freeze and I will have no sound from the app. If I force quit Firefox and re-open it, no sound will play from Firefox (I checked GNOME's sound settings).

Current system:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7, NixOS, 25.11 (Xantusia), 25.11.20250913.c23193b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/lvwgkdy9nrki8qcrdsqnpfrk7562m1dc-source`
```
- CPU: 11th Gen Intel(R) Core(TM) i7-1165G7 (8) @ 4.70 GHz
- GPU: Intel Iris Xe Graphics @ 1.30 GHz [Integrated]
- Using a second monitor through DP Alt. Mode
