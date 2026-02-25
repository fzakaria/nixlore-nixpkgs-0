From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-lovelace-modules.kiosk-mode: init at 10.0.1
Date: Wed, 25 Feb 2026 22:48:27 +0000
Message-ID: <494146.c3962598623@nixpkgs.nixlore.dev>
In-Reply-To: <494146@nixpkgs.nixlore.dev>
References: <494146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494146#issuecomment-3962598623
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After changing the fetch version you need to update the hash.

```
error: hash mismatch in fixed-output derivation '/nix/store/5ymv3lbfj0g2bighqqydwp3aj0i2s8y1-kiosk-mode-pnpm-deps.drv':
         specified: sha256-MPd4+aBdIJVIYs/Lc8krspEeXdHRcwO5aufotsl7nKU=
            got:    sha256-4pTI5d1Mn/GtbjkOAyemxXN2k2rRj8kYS4t2C6OLVSc=
