From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: add manpage of wpaperd
Date: Sat, 02 Aug 2025 16:08:14 +0000
Message-ID: <430409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430409
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the current wpaperd build just contains

```
➜ tree $(nix-build -A wpaperd)
/nix/store/np7v3nslah07if4hp6z68yz63iwx00nl-wpaperd-1.2.1
└── bin
    ├── wpaperctl
    └── wpaperd

2 directories, 2 files
```

but there seems to be a manpage available in the man folder of https://github.com/danyspin97/wpaperd 

cc      @DPDmancul
      @fsnkty

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430409
