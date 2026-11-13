From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.asus-ec-sensors: install module through modules_install
Date: Fri, 13 Nov 2026 03:37:49 +0000
Message-ID: <587487.r5885594720@nixpkgs.nixlore.dev>
In-Reply-To: <587487@nixpkgs.nixlore.dev>
References: <587487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587487#pullrequestreview-5885594720
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We can make this diff smaller by aligning more with the upstream make file.

```bash
eza --tree $(readlink ./result)
/nix/store/9aps3ya4awspal0akfid67226nmf4l9k-asus-ec-sensors-0.1.0-unstable-2025-12-11-6.18.63
└──  lib
    └──  modules
        └──  6.18.63
            └──  kernel
                └──  drivers
                    └──  hwmon
                        ├──  asus-ec-sensors.ko.cer
                        └──  asus-ec-sensors.ko.xz
```
