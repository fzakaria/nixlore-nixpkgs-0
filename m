From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.viser: 1.0.20 -> 1.0.27 + clean
Date: Mon, 11 May 2026 00:36:06 +0000
Message-ID: <514883.c4416781415@nixpkgs.nixlore.dev>
In-Reply-To: <514883@nixpkgs.nixlore.dev>
References: <514883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514883#issuecomment-4416781415
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix why-depends --derivation /nix/store/6kysdjd2p1fgizcaakz89igsnp2clh6y-python3.14-viser-1.0.27.drv /nix/store/sjdrb4dslgg7qbxm0xs0vr1x0g1xayp7-python3.13-ukkonen-1.1.0.drv
/nix/store/6kysdjd2p1fgizcaakz89igsnp2clh6y-python3.14-viser-1.0.27.drv
└───/nix/store/x279wibb83w4vys1qys0654ia7fdqwnf-pre-commit-4.5.1.drv
    └───/nix/store/zrrlvwxap5nxy11ajc4kr6zbbpbz2nzb-python3.13-identify-2.6.19.drv
        └───/nix/store/sjdrb4dslgg7qbxm0xs0vr1x0g1xayp7-python3.13-ukkonen-1.1.0.drv
```

pre-commit is the culprit
