From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: init at 18.0.11
Date: Mon, 01 Dec 2025 07:00:17 +0000
Message-ID: <453892.c3594877755@nixpkgs.nixlore.dev>
In-Reply-To: <453892@nixpkgs.nixlore.dev>
References: <453892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453892#issuecomment-3594877755
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW running the build on x86_64-linux yielded the following hash:

```
error: hash mismatch in fixed-output derivation '/nix/store/09l4ky1v08a83lw1a6sxn314k4f12mvb-ccusage-pnpm-deps.drv':
        likely URL: (unknown)
         specified: sha256-12F/FZrsmQAwghqgp7mZf319Zfx8MV/W34RcBBP3kT0=
            got:    sha256-2OHwZhbimvrT9uhlb2Exm7quVgPm1IETNEYP1iSAD+o=
```
