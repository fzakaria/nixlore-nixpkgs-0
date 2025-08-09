From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koodo-reader: set mac signing identity to null
Date: Sat, 09 Aug 2025 23:38:39 +0000
Message-ID: <432381.c3172239409@nixpkgs.nixlore.dev>
In-Reply-To: <432381@nixpkgs.nixlore.dev>
References: <432381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432381#issuecomment-3172239409
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build good 
```
koodo-reader> npm verbose cli /nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node /nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/npm
koodo-reader> npm info using npm@10.9.2
koodo-reader> npm info using node@v22.17.0
koodo-reader> npm verbose title npm rebuild cpu-features
koodo-reader> npm verbose argv "rebuild" "--loglevel" "verbose" "cpu-features"
koodo-reader> npm verbose logfile logs-max:10 dir:/nix/var/nix/builds/nix-build-koodo-reader-2.0.9.drv-17219-1408698715/tmp.8tKV5Dbv5I/.npm/_logs/2025-08-09T23_35_55_152Z-
koodo-reader> npm verbose logfile /nix/var/nix/builds/nix-build-koodo-reader-2.0.9.drv-17219-1408698715/tmp.8tKV5Dbv5I/.npm/_logs/2025-08-09T23_35_55_152Z-debug-0.log
koodo-reader> npm http fetch GET https://registry.npmjs.org/npm attempt 1 failed with ENOTFOUND
koodo-reader> \|/-\|npm info run cpu-features@0.0.10 install node_modules/cpu-features node buildcheck.js > buildcheck.gypi && node-gyp rebuild
koodo-reader> /-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\|/-\npm info run cpu-features@0.0.10 install { code: 0, signal: null }
koodo-reader> \rebuilt dependencies successfully
koodo-reader> \npm verbose cwd /nix/var/nix/builds/nix-build-koodo-reader-2.0.9.drv-17219-1408698715/source
koodo-reader> \npm verbose os Darwin 23.6.0
koodo-reader> \npm verbose node v22.17.0
koodo-reader> \npm verbose npm  v10.9.2
koodo-reader> \npm verbose exit 0
koodo-reader> \npm info ok
koodo-reader> \
koodo-reader> > koodo-reader@2.0.9 postinstall
koodo-reader> > sed 's/^#include .nan_scriptorigin\.h./\/\/ #include nan_scriptorigin.h/' ./node_modules/nan/nan.h > ./node_modules/nan/nan.h.new && mv ./node_modules/nan/nan.h.new ./node_modules/nan/nan.h && electron-builder install-app-deps
koodo-reader> 
koodo-reader>   • injecting environment  envFile=/nix/var/nix/builds/nix-build-koodo-reader-2.0.9.drv-17219-1408698715/source/electron-builder.env
koodo-reader>   • electron-builder  version=26.0.12
koodo-reader>   • loaded configuration  file=package.json ("build" field)
koodo-reader>   • executing @electron/rebuild  electronVersion=34.1.1 arch=arm64 buildFromSource=false appDir=./
koodo-reader>   • installing native dependencies  arch=arm64
koodo-reader>   • preparing       moduleName=better-sqlite3 arch=arm64
koodo-reader>   • finished        moduleName=better-sqlite3 arch=arm64
koodo-reader>   • preparing       moduleName=cpu-features arch=arm64
koodo-reader>   • finished        moduleName=cpu-features arch=arm64
koodo-reader>   • completed installing native dependencies
koodo-reader> \yarn run v1.22.22
koodo-reader> $ /nix/var/nix/builds/nix-build-koodo-reader-2.0.9.drv-17219-1408698715/source/node_modules/.bin/electron-builder --dir -c.electronDist=electron-dist -c.electronVersion=35.7.4
koodo-reader>   • injecting environment  envFile=/nix/var/nix/builds/nix-build-koodo-reader-2.0.9.drv-17219-1408698715/source/electron-builder.env
koodo-reader>   • electron-builder  version=26.0.12 os=23.6.0
koodo-reader>   • loaded configuration  file=package.json ("build" field)
koodo-reader>   • @electron/rebuild already used by electron-builder, please consider to remove excess dependency from devDependencies
koodo-reader> 
koodo-reader> To ensure your native dependencies are always matched electron version, simply add script `"postinstall": "electron-builder install-app-deps" to your `package.json`
koodo-reader>   • writing effective config  file=dist/builder-effective-config.yaml
koodo-reader>   • executing @electron/rebuild  electronVersion=35.7.4 arch=arm64 buildFromSource=false appDir=./
koodo-reader>   • installing native dependencies  arch=arm64
koodo-reader>   • preparing       moduleName=better-sqlite3 arch=arm64
koodo-reader>   • finished        moduleName=better-sqlite3 arch=arm64
koodo-reader>   • preparing       moduleName=cpu-features arch=arm64
koodo-reader>   • finished        moduleName=cpu-features arch=arm64
koodo-reader>   • completed installing native dependencies
koodo-reader>   • packaging       platform=darwin arch=arm64 electron=35.7.4 appOutDir=dist/mac-arm64
koodo-reader>   • custom electronDist provided but no zip found; assuming unpacked electron directory.  electronDist=electron-dist expectedFile=electron-v35.7.4-darwin-arm64.zip
koodo-reader>   • copying Electron  source=/nix/var/nix/builds/nix-build-koodo-reader-2.0.9.drv-17219-1408698715/source/electron-dist/Electron.app destination=/nix/var/nix/builds/nix-build-koodo-reader-2.0.9.drv-17219-1408698715/source/dist/mac-arm64/Electron.app
koodo-reader>   • skipped macOS application code signing  reason=, see https://electron.build/code-signing CSC_IDENTITY_AUTO_DISCOVERY=false
koodo-reader> ✨  Done in 39.30s.
koodo-reader> buildPhase completed in 1 minutes 53 seconds
koodo-reader> Running phase: installPhase
koodo-reader> Running phase: fixupPhase
koodo-reader> checking for references to /nix/var/nix/builds/nix-build-koodo-reader-2.0.9.drv-17219-1408698715/ in /nix/store/js0dwj9zd44n93hvfd5w6f6mfd6d0hx5-koodo-reader-2.0.9...
koodo-reader> patching script interpreter paths in /nix/store/js0dwj9zd44n93hvfd5w6f6mfd6d0hx5-koodo-reader-2.0.9
koodo-reader> stripping (with command strip and flags -S) in  /nix/store/js0dwj9zd44n93hvfd5w6f6mfd6d0hx5-koodo-reader-2.0.9/bin /nix/store/js0dwj9zd44n93hvfd5w6f6mfd6d0hx5-koodo-reader-2.0.9/Applications
```
