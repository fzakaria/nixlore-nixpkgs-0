From: "not-my-profile" <not-my-profile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] tailscale: 1.98.8 -> 1.98.9
Date: Sun, 26 Jul 2026 06:42:39 +0000
Message-ID: <545463.c5082403205@nixpkgs.nixlore.dev>
In-Reply-To: <545463@nixpkgs.nixlore.dev>
References: <545463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545463#issuecomment-5082403205
X-GitHub-Login: not-my-profile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You forgot to update the `vendorHash`. I opened #545860 to fix that. I'm confused how this built for you because for me it fails with the following error:

```
error: hash mismatch in fixed-output derivation '/nix/store/9j3b46qsqf4vr4x3lwr2ykbl35ql64lj-tailscale-1.98.9-go-modules.drv':
         specified: sha256-mbxLXR2TBgiwyVGfLmMR5xWk+0f66mPDas95Wla70Lk=
            got:    sha256-Sd2iLJ7eDfDYdIRuW4xuiKgzhQWJWGAnz97FJWrVRlE=
```
