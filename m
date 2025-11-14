From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Winboat: Fails to launch since electron update
Date: Fri, 14 Nov 2025 09:47:15 +0000
Message-ID: <461457.c3531867276@nixpkgs.nixlore.dev>
In-Reply-To: <461457@nixpkgs.nixlore.dev>
References: <461457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461457#issuecomment-3531867276
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to reproduce this error on the latest nixos-unstable rev `c5ae371f1a6a7fd27823bc500d9390b38c05fa55`.

However, I suggest trying the following
```nix
pkgs.winboat.override { electron = pkgs.electron_37; }
```
