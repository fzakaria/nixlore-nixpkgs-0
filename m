From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tidal-cycles-full: necessary sc3plugins missing
Date: Wed, 23 Sep 2026 20:03:46 +0000
Message-ID: <566278.c5802048249@nixpkgs.nixlore.dev>
In-Reply-To: <566278@nixpkgs.nixlore.dev>
References: <566278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566278#issuecomment-5802048249
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking the store, it looks like the `sounds` folder is pretty sparse:

```
$ ls /nix/store/3w387whdm7a6sy05n4nf83kl8cwdhkfd-tidal-cycles-full-1.10.1/share/SuperCollider/sounds
a11wlk01-44_1.aiff  a11wlk01.wav  SinedPink.aiff
```

Don't know if I'm barking up the right tree, but I got the idea from [here](https://uzu.lurk.org/t/technical-tour-of-a-tidal-system/147).
