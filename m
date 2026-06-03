From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libre-caslon: use installFonts
Date: Wed, 03 Jun 2026 23:00:29 +0000
Message-ID: <513799.r4423362184@nixpkgs.nixlore.dev>
In-Reply-To: <513799@nixpkgs.nixlore.dev>
References: <513799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513799#pullrequestreview-4423362184
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise sgtm:
```
eza --tree result/
 result/
└──  share/
    ├──  doc/
    │   └──  libre-caslon-1.002/
    │       ├──  FONTLOG.txt
    │       └── 󰂺 README.md
    └──  fonts/
        ├──  opentype/
        │   ├──  LibreCaslonDisplay-Regular.otf
        │   ├──  LibreCaslonText-Bold.otf
        │   ├──  LibreCaslonText-Italic.otf
        │   └──  LibreCaslonText-Regular.otf
        └──  truetype/
            ├──  LibreCaslonDisplay-Regular.ttf
            ├──  LibreCaslonText-Bold.ttf
            ├──  LibreCaslonText-Italic.ttf
            └──  LibreCaslonText-Regular.ttf
```
