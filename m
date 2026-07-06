From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailspring: no longer includes Mailspring.desktop
Date: Mon, 06 Jul 2026 11:08:53 +0000
Message-ID: <538021.c4892089250@nixpkgs.nixlore.dev>
In-Reply-To: <538021@nixpkgs.nixlore.dev>
References: <538021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538021#issuecomment-4892089250
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The icons are also not installed, and potentially other files from /share. For reference, the old package installed these files:
```
$ fd | grep share | grep -v 'share/mailspring'
share/
share/applications/
share/applications/Mailspring.desktop
share/doc/
share/doc/mailspring/
share/doc/mailspring/copyright
share/icons/
share/icons/hicolor/
share/icons/hicolor/128x128/
share/icons/hicolor/128x128/apps/
share/icons/hicolor/128x128/apps/mailspring.png
share/icons/hicolor/16x16/
share/icons/hicolor/16x16/apps/
share/icons/hicolor/16x16/apps/mailspring.png
share/icons/hicolor/256x256/
share/icons/hicolor/256x256/apps/
share/icons/hicolor/256x256/apps/mailspring.png
share/icons/hicolor/32x32/
share/icons/hicolor/32x32/apps/
share/icons/hicolor/32x32/apps/mailspring.png
share/icons/hicolor/64x64/
share/icons/hicolor/64x64/apps/
share/icons/hicolor/64x64/apps/mailspring.png
share/lintian/
share/lintian/overrides/
share/lintian/overrides/mailspring
share/metainfo/
share/metainfo/mailspring.appdata.xml
share/pixmaps/
share/pixmaps/mailspring.png
```
