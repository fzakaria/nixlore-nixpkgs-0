From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tamzen: use installFonts
Date: Thu, 21 May 2026 22:57:00 +0000
Message-ID: <522827.c4513423741@nixpkgs.nixlore.dev>
In-Reply-To: <522827@nixpkgs.nixlore.dev>
References: <522827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522827#issuecomment-4513423741
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
--- result-local
+++ result-remote
├── stat {}
│ @@ -1,7 +1,7 @@
│  
│    Size: 62        	Blocks: 8          IO Block: 4096   symbolic link
│  Device: 259,3	Access: (0777/lrwxrwxrwx)  Uid: ( 1000/sigmanificient)   Gid: (  100/   users)
│  
│ -Modify: 2026-05-21 22:56:27.824677798 +0000
│ +Modify: 2026-05-21 22:56:28.527917026 +0000
│   --- result-local/share
├── +++ result-remote/share
│ │   --- result-local/share/fonts
│ ├── +++ result-remote/share/fonts
│ │ ├── file list
│ │ │ @@ -1 +1,2 @@
│ │ │ -misc
│ │ │ +misc
│ │ │ +truetype
│ │ │   --- result-local/share/fonts/misc
│ │ ├── +++ result-remote/share/fonts/misc
│ │ │ ├── file list
│ │ │ │ @@ -1,57 +1,91 @@
│ │ │ │ +Powerline10x20.bdf
│ │ │ │ +Powerline5x9.bdf
│ │ │ │ +Powerline6x12.bdf
│ │ │ │ +Powerline7x13.bdf
│ │ │ │ +Powerline7x14.bdf
│ │ │ │ +Powerline8x15.bdf
│ │ │ │ +Powerline8x16.bdf
│ │ │ │ +Tamzen10x20b.bdf
│ │ │ │  Tamzen10x20b.otb
│ │ │ │  Tamzen10x20b.pcf
│ │ │ │ +Tamzen10x20r.bdf
│ │ │ │  Tamzen10x20r.otb
│ │ │ │  Tamzen10x20r.pcf
│ │ │ │ +Tamzen5x9b.bdf
│ │ │ │  Tamzen5x9b.otb
│ │ │ │  Tamzen5x9b.pcf
│ │ │ │ +Tamzen5x9r.bdf
│ │ │ │  Tamzen5x9r.otb
│ │ │ │  Tamzen5x9r.pcf
│ │ │ │ +Tamzen6x12b.bdf
│ │ │ │  Tamzen6x12b.otb
│ │ │ │  Tamzen6x12b.pcf
│ │ │ │ +Tamzen6x12r.bdf
│ │ │ │  Tamzen6x12r.otb
│ │ │ │  Tamzen6x12r.pcf
│ │ │ │ +Tamzen7x13b.bdf
│ │ │ │  Tamzen7x13b.otb
│ │ │ │  Tamzen7x13b.pcf
│ │ │ │ +Tamzen7x13r.bdf
│ │ │ │  Tamzen7x13r.otb
│ │ │ │  Tamzen7x13r.pcf
│ │ │ │ +Tamzen7x14b.bdf
│ │ │ │  Tamzen7x14b.otb
│ │ │ │  Tamzen7x14b.pcf
│ │ │ │ +Tamzen7x14r.bdf
│ │ │ │  Tamzen7x14r.otb
│ │ │ │  Tamzen7x14r.pcf
│ │ │ │ +Tamzen8x15b.bdf
│ │ │ │  Tamzen8x15b.otb
│ │ │ │  Tamzen8x15b.pcf
│ │ │ │ +Tamzen8x15r.bdf
│ │ │ │  Tamzen8x15r.otb
│ │ │ │  Tamzen8x15r.pcf
│ │ │ │ +Tamzen8x16b.bdf
│ │ │ │  Tamzen8x16b.otb
│ │ │ │  Tamzen8x16b.pcf
│ │ │ │ +Tamzen8x16r.bdf
│ │ │ │  Tamzen8x16r.otb
│ │ │ │  Tamzen8x16r.pcf
│ │ │ │ +TamzenForPowerline10x20b.bdf
│ │ │ │  TamzenForPowerline10x20b.otb
│ │ │ │  TamzenForPowerline10x20b.pcf
│ │ │ │ +TamzenForPowerline10x20r.bdf
│ │ │ │  TamzenForPowerline10x20r.otb
│ │ │ │  TamzenForPowerline10x20r.pcf
│ │ │ │ +TamzenForPowerline5x9b.bdf
│ │ │ │  TamzenForPowerline5x9b.otb
│ │ │ │  TamzenForPowerline5x9b.pcf
│ │ │ │ +TamzenForPowerline5x9r.bdf
│ │ │ │  TamzenForPowerline5x9r.otb
│ │ │ │  TamzenForPowerline5x9r.pcf
│ │ │ │ +TamzenForPowerline6x12b.bdf
│ │ │ │  TamzenForPowerline6x12b.otb
│ │ │ │  TamzenForPowerline6x12b.pcf
│ │ │ │ +TamzenForPowerline6x12r.bdf
│ │ │ │  TamzenForPowerline6x12r.otb
│ │ │ │  TamzenForPowerline6x12r.pcf
│ │ │ │ +TamzenForPowerline7x13b.bdf
│ │ │ │  TamzenForPowerline7x13b.otb
│ │ │ │  TamzenForPowerline7x13b.pcf
│ │ │ │ +TamzenForPowerline7x13r.bdf
│ │ │ │  TamzenForPowerline7x13r.otb
│ │ │ │  TamzenForPowerline7x13r.pcf
│ │ │ │ +TamzenForPowerline7x14b.bdf
│ │ │ │  TamzenForPowerline7x14b.otb
│ │ │ │  TamzenForPowerline7x14b.pcf
│ │ │ │ +TamzenForPowerline7x14r.bdf
│ │ │ │  TamzenForPowerline7x14r.otb
│ │ │ │  TamzenForPowerline7x14r.pcf
│ │ │ │ +TamzenForPowerline8x15b.bdf
│ │ │ │  TamzenForPowerline8x15b.otb
│ │ │ │  TamzenForPowerline8x15b.pcf
│ │ │ │ +TamzenForPowerline8x15r.bdf
│ │ │ │  TamzenForPowerline8x15r.otb
│ │ │ │  TamzenForPowerline8x15r.pcf
│ │ │ │ +TamzenForPowerline8x16b.bdf
│ │ │ │  TamzenForPowerline8x16b.otb
│ │ │ │  TamzenForPowerline8x16b.pcf
│ │ │ │ +TamzenForPowerline8x16r.bdf
│ │ │ │  TamzenForPowerline8x16r.otb
│ │ │ │ +TamzenForPowerline8x16r.pcf
│ │ │ │ -TamzenForPowerline8x16r.pcf
│ │ │ │ -fonts.dir
```
