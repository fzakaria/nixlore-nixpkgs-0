From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: add bin output
Date: Sun, 18 Jan 2026 08:14:42 +0000
Message-ID: <481217.r3675315985@nixpkgs.nixlore.dev>
In-Reply-To: <481217@nixpkgs.nixlore.dev>
References: <481217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481217#pullrequestreview-3675315985
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

The utils still seem to work.

The new layout looks reasonable:

```
$ exa -T result-bin/
result-bin
├── bin
│   ├── libwacom-list-devices
│   ├── libwacom-list-local-devices
│   ├── libwacom-show-stylus
│   └── libwacom-update-db
└── share
    └── man
        └── man1
            ├── libwacom-list-devices.1.gz
            ├── libwacom-list-local-devices.1.gz
            └── libwacom-show-stylus.1.gz
$ exa -T result/
result
├── lib
│   ├── libwacom.so -> libwacom.so.9
│   ├── libwacom.so.9 -> libwacom.so.9.0.0
│   ├── libwacom.so.9.0.0
│   └── udev
│       ├── hwdb.d
│       │   └── 65-libwacom.hwdb
│       └── rules.d
│           └── 65-libwacom.rules
└── share
    └── libwacom
        ├── layouts
        │   ├── *.svg
        ├── *.tablet
```
