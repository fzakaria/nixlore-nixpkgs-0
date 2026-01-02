From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroc-ice: fix build failure of forked mcpp
Date: Fri, 02 Jan 2026 06:44:24 +0000
Message-ID: <475929.r3622331609@nixpkgs.nixlore.dev>
In-Reply-To: <475929@nixpkgs.nixlore.dev>
References: <475929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475929#pullrequestreview-3622331609
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-build -A zeroc-ice
/nix/store/k46vh69zd83yjdkjwc58c8vppny5zff9-zeroc-ice-3.7.10
$ tree result
result
├── lib
│   ├── libGlacier2CryptPermissionsVerifier.so.37 -> libGlacier2CryptPermissionsVerifier.so.3.7.10
│   ├── libGlacier2CryptPermissionsVerifier.so.3.7.10
│   ├── libGlacier2.so -> libGlacier2.so.37
│   ├── libGlacier2.so.37 -> libGlacier2.so.3.7.10
│   ├── libGlacier2.so.3.7.10
│   ├── libIceBox.so -> libIceBox.so.37
│   ├── libIceBox.so.37 -> libIceBox.so.3.7.10
│   ├── libIceBox.so.3.7.10
│   ├── libIceDB.so.37 -> libIceDB.so.3.7.10
│   ├── libIceDB.so.3.7.10
│   ├── libIceDiscovery.so -> libIceDiscovery.so.37
│   ├── libIceDiscovery.so.37 -> libIceDiscovery.so.3.7.10
│   ├── libIceDiscovery.so.3.7.10
│   ├── libIceGrid.so -> libIceGrid.so.37
│   ├── libIceGrid.so.37 -> libIceGrid.so.3.7.10
│   ├── libIceGrid.so.3.7.10
│   ├── libIceLocatorDiscovery.so -> libIceLocatorDiscovery.so.37
│   ├── libIceLocatorDiscovery.so.37 -> libIceLocatorDiscovery.so.3.7.10
│   ├── libIceLocatorDiscovery.so.3.7.10
│   ├── libIcePatch2.so -> libIcePatch2.so.37
│   ├── libIcePatch2.so.37 -> libIcePatch2.so.3.7.10
│   ├── libIcePatch2.so.3.7.10
│   ├── libIce.so -> libIce.so.37
│   ├── libIce.so.37 -> libIce.so.3.7.10
│   ├── libIce.so.3.7.10
│   ├── libIceSSL.so -> libIceSSL.so.37
│   ├── libIceSSL.so.37 -> libIceSSL.so.3.7.10
│   ├── libIceSSL.so.3.7.10
│   ├── libIceStormService.so.37 -> libIceStormService.so.3.7.10
│   ├── libIceStormService.so.3.7.10
│   ├── libIceStorm.so -> libIceStorm.so.37
│   ├── libIceStorm.so.37 -> libIceStorm.so.3.7.10
│   ├── libIceStorm.so.3.7.10
│   ├── libIceXML.so.37 -> libIceXML.so.3.7.10
│   └── libIceXML.so.3.7.10
└── lib64 -> lib
```
