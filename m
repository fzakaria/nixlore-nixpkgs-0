From: "FelixLusseau" <FelixLusseau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdrive: init at 4.0.4
Date: Sun, 28 Jun 2026 11:22:19 +0000
Message-ID: <536261.c4825931484@nixpkgs.nixlore.dev>
In-Reply-To: <536261@nixpkgs.nixlore.dev>
References: <536261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536261#issuecomment-4825931484
X-GitHub-Login: FelixLusseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/1ebcf35a-b25f-4dc8-909e-f6c92b3818a4

I don't know why but kDrive is now appearing twice on my app launcher 🤔 Only one `.desktop` is available in my `share/applications` folder.
```bash
❯ cd /nix/store/wax5rj4v2c9zflzi5rb3jybs9pib5wqc-kdrive-3.8.5/
❯ tree
.
├── bin
│   ├── kDrive
│   ├── kDrive_client
│   └── sync-exclude.lst
├── include
│   ├── keychain
│   │   └── keychain.h
│   └── utf8proc.h
├── lib
│   ├── libkeychain.a
│   ├── libutf8proc.a
│   └── pkgconfig
│       └── libutf8proc.pc
└── share
    ├── applications
    │   └── kDrive_client.desktop
    ├── icons
    │   └── hicolor
    │       ├── 1024x1024
    │       │   └── apps
    │       │       └── kdrive-win.png
    │       ├── 128x128
    │       │   └── apps
    │       │       └── kdrive-win.png
    │       ├── 16x16
    │       │   └── apps
    │       │       └── kdrive-win.png
    │       ├── 24x24
    │       │   └── apps
    │       │       └── kdrive-win.png
    │       ├── 256x256
    │       │   └── apps
    │       │       └── kdrive-win.png
    │       ├── 32x32
    │       │   └── apps
    │       │       └── kdrive-win.png
    │       ├── 48x48
    │       │   └── apps
    │       │       └── kdrive-win.png
    │       ├── 512x512
    │       │   └── apps
    │       │       └── kdrive-win.png
    │       └── 64x64
    │           └── apps
    │               └── kdrive-win.png
    └── kDrive_client
        └── i18n
            ├── client_de.qm
            ├── client_es.qm
            ├── client_fr.qm
            ├── client_it.qm
            └── client_nl.qm

30 directories, 23 files
```
We should also rename `kDrive` to `kdrive` to follow the naming conventions of Nixpkgs.
