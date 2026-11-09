From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] servo: 0.7.0 -> 0.8.0
Date: Mon, 09 Nov 2026 15:31:42 +0000
Message-ID: <585514.c6743998339@nixpkgs.nixlore.dev>
In-Reply-To: <585514@nixpkgs.nixlore.dev>
References: <585514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585514#issuecomment-6743998339
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 Last 21 log lines:
 > Running phase: unpackPhase
 > unpacking source archive /nix/store/rpx4yqbkaa99rxhyx1klzrymwmmglpa7-source
 > source root is source
 > Executing cargoSetupPostUnpackHook
 > Finished cargoSetupPostUnpackHook
 > unpackPhase completed in 39 seconds
 > Running phase: patchPhase
 > Executing cargoSetupPostPatchHook
 > Validating consistency between /build/source/Cargo.lock and /build/servo-0.8.0-vendor/Cargo.lock
 > Finished cargoSetupPostPatchHook
 > Running phase: updateAutotoolsGnuConfigScriptsPhase
 > Running phase: configurePhase
 > Running phase: buildPhase
 > Executing cargoBuildHook
 > cargoBuildHook flags: -j 4 --target x86_64-unknown-linux-gnu --offline --profile release
 > error: rustc 1.95.0 is not supported by the following package:
 >   kstring@2.0.5 requires rustc 1.96.0
 > Either upgrade rustc or select compatible dependency versions with
 > `cargo update <name>@<current-ver> --precise <compatible-ver>`
 > where `<compatible-ver>` is the latest version supporting rustc 1.95.0
 >
 For full logs, run:
   nix log /nix/store/5jkqqi1nbbcizz0agavki3faxafybqj8-servo-0.8.0.drv
```
