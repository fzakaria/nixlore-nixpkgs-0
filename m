From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] firefox-{devedition,beta}-unwrapped: 144.0b9 -> 145.0b9
Date: Fri, 07 Nov 2025 17:51:57 +0000
Message-ID: <459417.c3503937655@nixpkgs.nixlore.dev>
In-Reply-To: <459417@nixpkgs.nixlore.dev>
References: <459417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459417#issuecomment-3503937655
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still failing but at a different point now:
```
In file included from Unified_mm_widget_cocoa1.mm:2:
/nix/var/nix/builds/nix-10098-3737624337/firefox-145.0/widget/cocoa/nsCocoaWindow.mm:7651:15: error: use of undeclared identifier 'NSGlassEffectView'
 7651 |             [[NSGlassEffectView alloc] initWithFrame:self.contentView.frame];
      |               ^
```
Full Log: [firefox.log](https://github.com/user-attachments/files/23423253/firefox.log)
