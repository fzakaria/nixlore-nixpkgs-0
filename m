From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpmml-evaluator: init at 1.7.7
Date: Mon, 27 Apr 2026 09:35:29 +0000
Message-ID: <507555.c4325827137@nixpkgs.nixlore.dev>
In-Reply-To: <507555@nixpkgs.nixlore.dev>
References: <507555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507555#issuecomment-4325827137
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
error: hash mismatch in fixed-output derivation '/nix/store/1lixmjjws2bfifb84mx8116gc58bbgz5-maven-deps-jpmml-evaluator-1.7.7.drv':
           likely URL: (unknown)
            specified: sha256-8dvM9g/X7lURUW5JPnmB4KGr1Y4WVK1T7/pHy8Y4aO4=
                  got: sha256-PBkRDMPF/btYROGs4bl71wl2em05N6T2Klf1qFZLHDI=
```
looks like upstream is secretly updating their releases... Would you mind raising this issue with them? If this continues to happen and this is packaged for nix, it will cause build failures.
