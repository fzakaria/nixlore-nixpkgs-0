From: "Blu3SoulsIT" <Blu3SoulsIT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/graphical-desktop: avoid writing empty Option values to 00-keyboard.conf
Date: Sun, 12 Jul 2026 08:47:06 +0000
Message-ID: <540934.r4679725423@nixpkgs.nixlore.dev>
In-Reply-To: <540934@nixpkgs.nixlore.dev>
References: <540934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540934#pullrequestreview-4679725423
X-GitHub-Login: Blu3SoulsIT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't comment on the why this works but this alleviates the issue described [here](https://github.com/NixOS/nixpkgs/issues/540709).

localectl output:
```
System Locale: LANG=en_US.UTF-8
               LC_NUMERIC=de_DE.UTF-8
               LC_TIME=de_DE.UTF-8
               LC_MONETARY=de_DE.UTF-8
               LC_PAPER=de_DE.UTF-8
               LC_NAME=de_DE.UTF-8
               LC_ADDRESS=de_DE.UTF-8
               LC_TELEPHONE=de_DE.UTF-8
               LC_MEASUREMENT=de_DE.UTF-8
               LC_IDENTIFICATION=de_DE.UTF-8
    VC Keymap: (unset)                      
   X11 Layout: de
    X11 Model: pc104
  X11 Options: terminate:ctrl_alt_bksp```
