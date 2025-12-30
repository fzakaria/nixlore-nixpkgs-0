From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: canon-cups-ufr2: error when processing prints
Date: Tue, 30 Dec 2025 23:47:32 +0000
Message-ID: <440634.c3700868578@nixpkgs.nixlore.dev>
In-Reply-To: <440634@nixpkgs.nixlore.dev>
References: <440634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440634#issuecomment-3700868578
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, thanks for testing! 

I  just copy the whole `package.nix` into my NixOS configuration and use an overlay like this for testing:

```nix
  nixpkgs.overlays = [ (final: prev:
    {
      canon-cups-ufr2 = prev.callPackage ./pkgs/canon-cups-ufr2.nix {};
    }) ];
```
