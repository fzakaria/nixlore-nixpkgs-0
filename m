From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Sat, 01 Aug 2026 06:08:34 +0000
Message-ID: <547296.c5150120556@nixpkgs.nixlore.dev>
In-Reply-To: <547296@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#issuecomment-5150120556
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also check the `mimapps.list` and `mimeinfo.cache` in there. Should see something like this in the list:
```
[Default Applications]

x-scheme-handler/nxm=amethystmodmanager-nxm.desktop
[Added Associations]
x-scheme-handler/nxm=amethystmodmanager-nxm.desktop
```
```
[MIME Cache]
...
x-scheme-handler/nxm=amethystmodmanager-nxm.desktop;cdumm-nxm.desktop;
```
You might have additional mod managers like in my example `cdumm-nxm.desktop` in use, but that won't work since it's not overriding the default application.
