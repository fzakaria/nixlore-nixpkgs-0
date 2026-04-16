From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m8c: 1.7.10 -> 2.2.3
Date: Thu, 16 Apr 2026 23:13:00 +0000
Message-ID: <510664.c4264041439@nixpkgs.nixlore.dev>
In-Reply-To: <510664@nixpkgs.nixlore.dev>
References: <510664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510664#issuecomment-4264041439
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [non-blocking] Upstream has a desktop entry and some icons that should probably be copied to `$out/share` https://github.com/laamaa/m8c/tree/main/package/share.

[Upstream](https://github.com/laamaa/m8c/blob/dbf61664f46c73c66552ace2ef71e8311d743125/flake.nix#L27) actually has a flake that uses `cmake` and `copyDesktopItems` in the `nativeBuildInputs`. Edited the derivation, thanks for the suggestion :)

  Derivation output
```sh
$ nix run nixpkgs#tree result/
result/
├── bin
│   ├── gamecontrollerdb.txt
│   └── m8c
└── share
    ├── applications
    │   └── m8c.desktop
    ├── doc
    │   └── m8c
    │       ├── AUDIOGUIDE.md
    │       ├── LICENSE
    │       └── README.md
    └── icons
        └── hicolor
            ├── 1024x1024
            │   └── apps
            │       └── m8c.png
            ├── 128x128
            │   └── apps
            │       └── m8c.png
            ├── 256x256
            │   └── apps
            │       └── m8c.png
            ├── 32x32
            │   └── apps
            │       └── m8c.png
            ├── 48x48
            │   └── apps
            │       └── m8c.png
            ├── 512x512
            │   └── apps
            │       └── m8c.png
            └── 64x64
                └── apps
                    └── m8c.png

22 directories, 13 files
```
