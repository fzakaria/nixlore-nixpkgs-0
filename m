From: "senorsmile" <senorsmile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway: coredump starting around mid Sept 2025
Date: Wed, 15 Oct 2025 19:44:32 +0000
Message-ID: <449198.c3408001530@nixpkgs.nixlore.dev>
In-Reply-To: <449198@nixpkgs.nixlore.dev>
References: <449198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449198#issuecomment-3408001530
X-GitHub-Login: senorsmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eyJhb you must be applying the overlay while on nixos-unstable.  
I noticed wlroots wasn't changing for me.  On the Sep 1 commit, I'm at
```
# nix-store --query --requisites /run/current-system | grep wlroots
/nix/store/9qv1za7ciaj6mm1m6fp40f4ygsimk25f-wlroots-0.18.2
```
