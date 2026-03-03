From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] figtree: use installFonts hook
Date: Tue, 03 Mar 2026 18:43:01 +0000
Message-ID: <496271.c3992913572@nixpkgs.nixlore.dev>
In-Reply-To: <496271@nixpkgs.nixlore.dev>
References: <496271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496271#issuecomment-3992913572
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note: This changes the output from:

```
$out/share/fonts
├── opentype
│   └──figtree
│      ├── Figtree-Black.otf
│      ├── ...
└── truetype
    └──figtree
       ├── Figtree-Black.ttf
       ├── ...
```

to:


```
$out/share/fonts/
├── opentype
│   ├── Figtree-Black.otf
│   ├── ...
└── truetype
    ├── Figtree-Black.ttf
    ├── ...
```

I assume this is fine?
