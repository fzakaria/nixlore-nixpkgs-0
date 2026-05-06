From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpod-desktop: 0.6.15 -> 0.22.1
Date: Wed, 06 May 2026 14:13:45 +0000
Message-ID: <517281.c4388954639@nixpkgs.nixlore.dev>
In-Reply-To: <517281@nixpkgs.nixlore.dev>
References: <517281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517281#issuecomment-4388954639
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```rs
> error: failed to run custom build command for `devpod-desktop v0.1.0 (/build/source/desktop/src-tauri)`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/source/desktop/target/release/build/devpod-desktop-265d7dc2c18a513f/build-script-build` (exit status: 1)
       >   --- stdout
       >   cargo:rerun-if-env-changed=TAURI_CONFIG
       >   cargo:rustc-check-cfg=cfg(desktop)
       >   cargo:rustc-cfg=desktop
       >   cargo:rustc-check-cfg=cfg(mobile)
       >   cargo:rerun-if-changed=/build/source/desktop/src-tauri/tauri.conf.json
       >   cargo:rerun-if-changed=/build/source/desktop/src-tauri/tauri.linux.conf.json
       >   cargo:rustc-env=TAURI_ANDROID_PACKAGE_NAME_APP_NAME=devpod
       >   cargo:rustc-env=TAURI_ANDROID_PACKAGE_NAME_PREFIX=sh_loft
       >   cargo:rustc-check-cfg=cfg(dev)
       >   cargo:PERMISSION_FILES_PATH=/build/source/desktop/target/x86_64-unknown-linux-gnu/release/build/devpod-desktop-535c606c0f47c689/out/app-manifest/__app__-permission-files
       >   cargo:rerun-if-changed=capabilities
       >   cargo:rerun-if-env-changed=REMOVE_UNUSED_COMMANDS
       >   cargo:rustc-env=TAURI_ENV_TARGET_TRIPLE=x86_64-unknown-linux-gnu
       >   resource path `bin/devpod-x86_64-unknown-linux-gnu` doesn't exist
       > warning: build failed, waiting for other jobs to finish...
       >        Error failed to build app: failed to build app
```
have been debugging for a few hours, if anybody knows where this error is coming from let me know.
