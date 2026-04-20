From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: language packs don't enable on 149
Date: Mon, 20 Apr 2026 17:39:49 +0000
Message-ID: <509190.c4283010215@nixpkgs.nixlore.dev>
In-Reply-To: <509190@nixpkgs.nixlore.dev>
References: <509190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509190#issuecomment-4283010215
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know how large the lw/ff language files are, though

84K in gzip, 1.1M in plain: https://codeberg.org/librewolf/source/archive/main:l10n.tar.gz

```console
$ dust -rx source-main_l10n.tar.gz
84K └── source-main_l10n.tar.gz│█████████████████████████████████████████████ │ 100%

$ dust -rx source # unpacked
1.1M └─┬ source     │████████████████████████████████████████████████████████ │ 100%
 40K   ├─┬ sq       │██                                                       │   4%
 32K   │ └── browser│██                                                       │   3%
 36K   ├─┬ zh-CN    │██                                                       │   3%
 32K   │ └── browser│██                                                       │   3%
 36K   ├─┬ sv-SE    │██                                                       │   3%
 32K   │ └── browser│██                                                       │   3%
 36K   ├─┬ pl       │██                                                       │   3%
 32K   │ └── browser│██                                                       │   3%
 36K   ├─┬ nl       │██                                                       │   3%
 32K   │ └── browser│██                                                       │   3%
 36K   ├─┬ ko       │██                                                       │   3%
 32K   │ └── browser│██                                                       │   3%
 36K   ├─┬ kmr      │██                                                       │   3%
 32K   │ └── browser│██                                                       │   3%
 36K   ├─┬ hu       │██                                                       │   3%
 32K   │ └── browser│██                                                       │   3%
 36K   ├─┬ gl       │██                                                       │   3%
 32K   │ └── browser│██                                                       │   3%
 36K   ├─┬ fr       │██                                                       │   3%
 32K   │ └── browser│██                                                       │   3%
 36K   ├─┬ et       │██                                                       │   3%
 32K   │ └── browser│██                                                       │   3%
 36K   ├─┬ de       │██                                                       │   3%
 32K   │ └── browser│██                                                       │   3%
 36K   ├─┬ cs       │██                                                       │   3%
 32K   │ └── browser│██                                                       │   3%
 32K   ├─┬ zh-TW    │██                                                       │   3%
 28K   │ └── browser│██                                                       │   2%
 32K   ├── uk       │██                                                       │   3%
 32K   ├── tr       │██                                                       │   3%
 32K   ├── ru       │██                                                       │   3%
 32K   ├── pt-BR    │██                                                       │   3%
 32K   ├── it       │██                                                       │   3%
 32K   ├── id       │██                                                       │   3%
 32K   ├── fi       │██                                                       │   3%
 32K   ├── en-US    │██                                                       │   3%
 32K   ├── el       │██                                                       │   3%
 32K   ├── ca       │██                                                       │   3%
 32K   └── ar       │██                                                       │   3%
```
