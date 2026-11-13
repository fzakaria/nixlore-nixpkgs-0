From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ajantv2: install module through modules_install
Date: Fri, 13 Nov 2026 04:27:08 +0000
Message-ID: <587470.r5886020825@nixpkgs.nixlore.dev>
In-Reply-To: <587470@nixpkgs.nixlore.dev>
References: <587470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587470#pullrequestreview-5886020825
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think that we can make this diff smaller by not manually setting the `installFlags` thus allowing us to inline a constant.

```bash
eza --tree $(readlink ./result)
/nix/store/laj4vh2la3550w8qhk135m90pzjirs9i-18.0.0-18.0.0-6.18.63
└── lib
    └── modules
        └── 6.18.63
            └── updates
                ├── ajantv2.ko.cer
                ├── ajantv2.ko.xz
                ├── ajardma.ko.cer
                └── ajardma.ko.xz
```
