From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys-slang: init at 0-unstable-2025-12-15
Date: Sun, 11 Jan 2026 00:52:07 +0000
Message-ID: <472800.rc2679125176@nixpkgs.nixlore.dev>
In-Reply-To: <472800.patch.ca86215dbdf6@nixpkgs.nixlore.dev>
References: <472800@nixpkgs.nixlore.dev> <472800.patch.ca86215dbdf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472800#discussion_r2679125176
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys-slang/package.nix b/pkgs/by-name/yo/yosys-slang/package.nix

Are you using a mismatched hash?

```shell
error: hash mismatch in fixed-output derivation '/nix/store/xbll4rvd5isyd50g3i36dlib3dx3q4rc-source.drv':
         specified: sha256-7axr4JyxTtnCbI6l23A9LoBco3b3bqEMKoTEc1KNOQI=
            got:    sha256-t1kaHzvk1oPa6qALIzD2IpirtkqFBBP+DoD6ndTtafQ=
```
