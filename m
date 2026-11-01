From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6Packages: avoid using kdePackages
Date: Sun, 01 Nov 2026 12:19:49 +0000
Message-ID: <528151.c6557849548@nixpkgs.nixlore.dev>
In-Reply-To: <528151@nixpkgs.nixlore.dev>
References: <528151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151#issuecomment-6557849548
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to make `qt6Packages` not use a `kdePackages` argument. I did that by transitioning some of these problematic packages to top-level (and not to `kdePackages`.

I intend to merge this _after_ the upcoming release's branch-off, so there should be enough time for anyone to reply. Maintainers are:

- `fcitx5-configtool` maintainers: [ @poscat0x04 ]
- `fcitx5-with-addons` maintainers: [ @poscat0x04 ]
- `kdePackages.kquickimageeditor` maintainers: [ @K900 @NickCao @SuperSandro2000 @FRidh @LunNova @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg ]
- `ktactilefeedback` maintainers: [ @OPNA2608 ]
- `lomiri` maintainers: [  ]
- `qt6Packages.qtstyleplugin-kvantum` maintainers: [ @romildo @Scrumplex ]
- `sierra-breeze-enhanced` maintainers: [ @A1ca7raz ]
