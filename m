From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: quartus-prime-lite
Date: Sat, 03 Oct 2026 07:07:59 +0000
Message-ID: <569588.c5966625959@nixpkgs.nixlore.dev>
In-Reply-To: <569588@nixpkgs.nixlore.dev>
References: <569588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569588#issuecomment-5966625959
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like all the device file URLs return a new, but same across devices, hash (`sha256-xu9EDctO4yQd/crA6pTCfpvlGKllSEK58c7ZPvDmBN0=`):

```
error: hash mismatch in fixed-output derivation '/nix/store/2zpn948kaxgg09g2x490c1fw3sya3nhf-max10-25.1std.0.1129.qdz.drv':
           likely URL: (unknown)
            specified: sha256-gFeESwuRwrp+8rN7GYbRmOxPGDHMm+ClLRjl/rTBnOk=
                  got: sha256-xu9EDctO4yQd/crA6pTCfpvlGKllSEK58c7ZPvDmBN0=
        expected path: /nix/store/mgnk7hb41ckxkp41qr8yjdaqlwn2003p-max10-25.1std.0.1129.qdz
             got path: /nix/store/7qjj6wlw709sh7ywk4jx56z266jb72y6-max10-25.1std.0.1129.qdz
error: hash mismatch in fixed-output derivation '/nix/store/jzhjrq4l0sylkndddxdxrnfzwi2i5ckn-max10-25.1std.0.1129.qdz.drv':
           likely URL: (unknown)
            specified: sha256-gFeESwuRwrp+8rN7GYbRmOxPGDHMm+ClLRjl/rTBnOk=
                  got: sha256-xu9EDctO4yQd/crA6pTCfpvlGKllSEK58c7ZPvDmBN0=
        expected path: /nix/store/mgnk7hb41ckxkp41qr8yjdaqlwn2003p-max10-25.1std.0.1129.qdz
             got path: /nix/store/7qjj6wlw709sh7ywk4jx56z266jb72y6-max10-25.1std.0.1129.qdz
error: hash mismatch in fixed-output derivation '/nix/store/hpj38dpgcmh8gycgyzd2mk04c9l2glp4-cyclone-25.1std.0.1129.qdz.drv':
           likely URL: (unknown)
            specified: sha256-lKOYy61BHxY4OyonxADg6d7IGwckGX8zu0x6dpGB5Lo=
                  got: sha256-xu9EDctO4yQd/crA6pTCfpvlGKllSEK58c7ZPvDmBN0=
        expected path: /nix/store/rgx2z0risaz6jgp6qqpzi3651mpjnwbx-cyclone-25.1std.0.1129.qdz
             got path: /nix/store/c9iwqs2bmgc0hf65r4x6sldj3mbjkciz-cyclone-25.1std.0.1129.qdz
```
