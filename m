From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-look: move icon to spec-compliant location
Date: Sat, 07 Mar 2026 01:09:46 +0000
Message-ID: <496414.r3906844424@nixpkgs.nixlore.dev>
In-Reply-To: <496414@nixpkgs.nixlore.dev>
References: <496414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496414#pullrequestreview-3906844424
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Something is wrong here
```
result
├── bin
│   └── nwg-look
└── share
    ├── applications
    │   └── nwg-look.desktop
    ├── icons
    │   └── hicolor
    │       └── scalable
    │           └── apps
    └── nwg-look
        ├── langs
        │   ├── cs_CZ.json
        │   ├── en_US.json
        │   ├── ja_JP.json
        │   ├── pl_PL.json
        │   ├── ru_RU.json
        │   ├── tr_TR.json
        │   └── zh_CN.json
        └── main.glade
```

`apps` is the svg and is executable!
