From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tribler: Namespace Gtk not available
Date: Mon, 23 Feb 2026 15:07:38 +0000
Message-ID: <493351.c3945311137@nixpkgs.nixlore.dev>
In-Reply-To: <493351@nixpkgs.nixlore.dev>
References: <493351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493351#issuecomment-3945311137
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it does work if I launch tribler from a nix-shell : 
```
nix-shell -p tribler
tribler
```
but it doesn't work if I install tribler like that : 
```
  environment.systemPackages = with pkgs; [
    tribler
  ];
```
