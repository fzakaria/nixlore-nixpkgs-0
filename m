From: "minksd" <minksd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.goland: Xwayland does not work correctly, works in 25.05
Date: Thu, 04 Dec 2025 01:13:44 +0000
Message-ID: <467636.c3609493479@nixpkgs.nixlore.dev>
In-Reply-To: <467636@nixpkgs.nixlore.dev>
References: <467636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467636#issuecomment-3609493479
X-GitHub-Login: minksd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to replicate this using
```
nix run nixpkgs/nixos-25.05#jetbrains.goland
```
and
```
nix run nixpkgs/nixos-25.11#jetbrains.goland
```

The 25.05 window used my set cursor theme, while the 25.11 window used the default X11 cursor theme.
