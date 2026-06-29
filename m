From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] euro-office-desktopeditors: init at 9.3.1-dev.1
Date: Mon, 29 Jun 2026 01:41:15 +0000
Message-ID: <536503.c4828256731@nixpkgs.nixlore.dev>
In-Reply-To: <536503@nixpkgs.nixlore.dev>
References: <536503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536503#issuecomment-4828256731
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to run I get
```
[onny@nixos:~/projects/nixpkgs]$ ./result/bin/euro-office-desktopeditors 
/nix/store/zzsr425hsc5l299k31rn0z267h4z22b9-euro-office-desktopeditors-9.4.0/share/desktopeditors/DesktopEditors: symbol lookup error: /nix/store/zzsr425hsc5l299k31rn0z267h4z22b9-euro-office-desktopeditors-9.4.0/share/desktopeditors/DesktopEditors: undefined symbol: XXXXXX, version GLIBC_2.2.5
```
maybe you can help out? @nh2 @GTrunSec 

I'm using the deb file which is included in the linux-packages-amd64 artifact https://github.com/Euro-Office/DesktopEditors/actions/runs/28295624289
