From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legends-of-equestria: 2025.05.001 -> 2025.06.002
Date: Tue, 30 Dec 2025 12:31:40 +0000
Message-ID: <475230.c3699214289@nixpkgs.nixlore.dev>
In-Reply-To: <475230@nixpkgs.nixlore.dev>
References: <475230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475230#issuecomment-3699214289
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification FAILED

- PR: #475230
- Attribute: `legends-of-equestria`
- System: `x86_64-linux`

### Step 1: Build `.src`

- **Command**: `nix-build --no-out-link --substituters '' --expr 'with import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; legends-of-equestria.src'`
- **Status**: Exit Code: 0

src Build Logs (Last 100 lines)
```
...
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/Plugins/discord_game_sdk.so  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/Plugins/lib_burst_generated.so  
   creating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/Resources/
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/Resources/unity default resources  
 extracting: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/Resources/UnityPlayer.png  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/Resources/unity_builtin_extra  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/resources.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/resources.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/resources.resource  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/RuntimeInitializeOnLoads.json  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/ScriptingAssemblies.json  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets0.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets0.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets0.resource  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets1.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets1.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets10.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets10.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets11.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets11.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets11.resource  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets12.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets12.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets13.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets13.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets13.resource  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets14.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets14.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets15.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets15.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets15.resource  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets16.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets16.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets16.resource  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets17.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets17.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets18.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets18.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets19.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets19.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets2.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets2.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets2.resource  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets20.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets20.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets21.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets21.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets21.resource  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets22.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets22.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets23.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets23.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets24.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets24.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets25.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets25.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets26.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets26.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets27.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets27.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets28.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets28.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets29.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets29.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets3.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets3.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets30.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets30.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets4.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets4.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets4.resource  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets5.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets5.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets5.resource  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets6.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets6.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets6.resource  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets7.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets7.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets8.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets8.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets9.assets  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets9.assets.resS  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/sharedassets9.resource  
   creating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/StreamingAssets/
   creating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/StreamingAssets/aa/
   creating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/StreamingAssets/aa/AddressablesLink/
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/StreamingAssets/aa/AddressablesLink/link.xml  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/StreamingAssets/aa/catalog.bin  
 extracting: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/StreamingAssets/aa/catalog.hash  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/StreamingAssets/aa/settings.json  
   creating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/StreamingAssets/aa/StandaloneLinux64/
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/StreamingAssets/aa/StandaloneLinux64/9a084c316b0d660c8c61d8bc56aba0c1_monoscripts_e6991c883cfa4f99f094c01925bfdc5f.bundle  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/StreamingAssets/aa/StandaloneLinux64/9a084c316b0d660c8c61d8bc56aba0c1_unitybuiltinassets_ffd96eda004c03244ec2c9f36ec08655.bundle  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/StreamingAssets/aa/StandaloneLinux64/defaultlocalgroup_assets_all_945a1a864358e35b95acde7e126b4f3a.bundle  
   creating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/StreamingAssets/img/
 extracting: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/StreamingAssets/img/menu_button_bright.png  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/LoE_Data/StreamingAssets/Styles.cgs  
  inflating: /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe/UnityPlayer.so  
/nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe
```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).legends-of-equestria'`
- **Status**: Exit Code: 1

Package Build Logs
```
these 2 derivations will be built:
  /nix/store/bvbci4rrzcids30ds277z246n5kic4y6-legends-of-equestria.desktop.drv
  /nix/store/8q1szp9dg8wp9w9hs7w7y5vyh7qhsdb0-legends-of-equestria-2025.06.002.drv
these 2 paths will be fetched (1.6 MiB download, 8.7 MiB unpacked):
  /nix/store/m4mscsv912sk7a6mw2nbhv66nsiap9s2-pulseaudio-17.0
  /nix/store/10rgdd1ckkq1xg8xyaxjll0bfgsdw22j-xorg-sys-opengl-3
copying path '/nix/store/m4mscsv912sk7a6mw2nbhv66nsiap9s2-pulseaudio-17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/10rgdd1ckkq1xg8xyaxjll0bfgsdw22j-xorg-sys-opengl-3' from 'https://cache.nixos.org'...
building '/nix/store/bvbci4rrzcids30ds277z246n5kic4y6-legends-of-equestria.desktop.drv'...
building '/nix/store/8q1szp9dg8wp9w9hs7w7y5vyh7qhsdb0-legends-of-equestria-2025.06.002.drv'...
legends-of-equestria> Running phase: unpackPhase
legends-of-equestria> unpacking source archive /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe
legends-of-equestria> source root is mega-loe
legends-of-equestria> Running phase: patchPhase
legends-of-equestria> Running phase: updateAutotoolsGnuConfigScriptsPhase
legends-of-equestria> Running phase: configurePhase
legends-of-equestria> no configure script, doing nothing
legends-of-equestria> Running phase: glibPreInstallPhase
legends-of-equestria> Running phase: installPhase
legends-of-equestria> cp: missing destination file operand after '/nix/store/3say90d547kgrp69994vpmwpc8aw66dg-legends-of-equestria-2025.06.002/lib/legends-of-equestria'
legends-of-equestria> Try 'cp --help' for more information.
error: Cannot build '/nix/store/8q1szp9dg8wp9w9hs7w7y5vyh7qhsdb0-legends-of-equestria-2025.06.002.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/3say90d547kgrp69994vpmwpc8aw66dg-legends-of-equestria-2025.06.002
       Last 11 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/v4k976g4f2m8hx2baa0h06kpiqxgnkaw-mega-loe
       > source root is mega-loe
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: glibPreInstallPhase
       > Running phase: installPhase
       > cp: missing destination file operand after '/nix/store/3say90d547kgrp69994vpmwpc8aw66dg-legends-of-equestria-2025.06.002/lib/legends-of-equestria'
       > Try 'cp --help' for more information.
       For full logs, run:
         nix log /nix/store/8q1szp9dg8wp9w9hs7w7y5vyh7qhsdb0-legends-of-equestria-2025.06.002.drv

```
