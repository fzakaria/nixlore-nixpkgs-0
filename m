From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legends-of-equestria: 2025.05.001 -> 2025.06.002
Date: Thu, 01 Jan 2026 02:36:01 +0000
Message-ID: <475230.c3703186306@nixpkgs.nixlore.dev>
In-Reply-To: <475230@nixpkgs.nixlore.dev>
References: <475230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475230#issuecomment-3703186306
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #475230
- Attribute: `legends-of-equestria`
- System: `x86_64-linux`

### Step 1: Build `.src`

- **Command**: `nix-build --no-out-link --substituters '' --expr 'with import /tmp/nix-shell.oUkoCd/.tmpttThLj/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; legends-of-equestria.src'`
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

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /tmp/nix-shell.oUkoCd/.tmpttThLj/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).legends-of-equestria'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
legends-of-equestria>           PosixPath('/nix/store/85clx3b0xkdf58jn161iy80y5223ilbi-compress-man-pages.sh/lib'),
legends-of-equestria>           PosixPath('/nix/store/p3l1a5y7nllfyrjn2krlwgcc3z0cd3fq-make-symlinks-relative.sh/lib'),
legends-of-equestria>           PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
legends-of-equestria>           PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
legends-of-equestria>           PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
legends-of-equestria>           PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
legends-of-equestria>           PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
legends-of-equestria>           PosixPath('/nix/store/x8c40nfigps493a07sdr2pm5s9j1cdc0-patch-shebangs.sh/lib'),
legends-of-equestria>           PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
legends-of-equestria>           PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
legends-of-equestria>           PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
legends-of-equestria>           PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
legends-of-equestria>           PosixPath('/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/lib'),
legends-of-equestria>           PosixPath('/nix/store/dwiyp91lmxq864plaas14jm14m87sg3f-binutils-wrapper-2.44/lib'),
legends-of-equestria>           PosixPath('/nix/store/b7kx9bkjsma9wslr1cg0316m5jy450l8-gcc-15.2.0-libgcc/lib'),
legends-of-equestria>           PosixPath('/nix/store/wd6lqkzpll686i5q9snd1c9c7glhcqqi-cairo-1.18.4-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/pp2fbp19cabbdb2dhslf3qnxbsyyvnxm-fontconfig-2.17.1-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/ss8rcralsb3b192371ma7kn9wvl3kdx4-freetype-2.13.3-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/srnvjrr38j7xmpcmjpndd6mw31lsfjrl-zlib-1.3.1-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/c2qsgf2832zi4n29gfkqgkjpvmbmxam6-zlib-1.3.1/lib'),
legends-of-equestria>           PosixPath('/nix/store/c828rss7q5rra33phplrb12ayv2p9vgw-bzip2-1.0.8-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/p61ba9fdgx3358bpp18hv4rslf6n5bq6-bzip2-1.0.8-bin/lib'),
legends-of-equestria>           PosixPath('/nix/store/0c22zivvf0yspdvr2960rvmjgiwwi5wm-bzip2-1.0.8/lib'),
legends-of-equestria>           PosixPath('/nix/store/aq62vlf3liwp8rpgn6wp0wsf3wbhcpqb-brotli-1.2.0-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/rj1cvkpc8nijyg7mv90c58s4kkhz3fiq-brotli-1.2.0-lib/lib'),
legends-of-equestria>           PosixPath('/nix/store/sk8x7aabysn1wr89i6a813ffii4x7i8w-brotli-1.2.0/lib'),
legends-of-equestria>           PosixPath('/nix/store/li0sf0lhm30c83s1vi6filranamk9q3c-libpng-apng-1.6.52-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/94dcyz2ssdhr0s2srnafpj49ia6shsn1-libpng-apng-1.6.52/lib'),
legends-of-equestria>           PosixPath('/nix/store/cvckjvajk2pdlx7i573fnd7ycrl46f17-freetype-2.13.3/lib'),
legends-of-equestria>           PosixPath('/nix/store/5pzrv0bbcpw6pq4wi6vhjjv597ki2346-fontconfig-2.17.1-bin/lib'),
legends-of-equestria>           PosixPath('/nix/store/va64srrrxljdrkh4w7y97gl3rzj6dgj9-fontconfig-2.17.1-lib/lib'),
legends-of-equestria>           PosixPath('/nix/store/1cnvyk57f3wqlmbpidz0x2824ip9f8ly-pixman-0.46.4/lib'),
legends-of-equestria>           PosixPath('/nix/store/z7yvs4816g5xgmcj8122h0w97y5aa6l0-libxext-1.3.6-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/vfvnfnq9xb69gzxqv1s5kbpldi99bzr2-xorgproto-2024.1/lib'),
legends-of-equestria>           PosixPath('/nix/store/fjp9qs2ww92pyag83fgq7amvqhph1dk7-libxau-1.0.12-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/whgxask7xm93jimlqrc2gm3j46p038gi-libxau-1.0.12/lib'),
legends-of-equestria>           PosixPath('/nix/store/zshby6nalhw4mvap0rr97hv042808c2k-libxext-1.3.6/lib'),
legends-of-equestria>           PosixPath('/nix/store/b4vxwmm7dr91x6ihh052k8ksxx5lybmj-libxrender-0.9.12-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/vx5qrqwr1600p7db7ahykcgqbakk7gzc-libx11-1.8.12-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/ii3ybky5dqjikcrw7vdnh1j76ssy0ycm-libx11-1.8.12/lib'),
legends-of-equestria>           PosixPath('/nix/store/8xmc6wk01sgy6djqchvwf168vk6sp0qa-libxrender-0.9.12/lib'),
legends-of-equestria>           PosixPath('/nix/store/g3xkwyfnh4lifwyx6kmhnpz9bw2540hm-libxcb-1.17.0-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/m0jzvlr5gl7zvdn0fr7c09mjwx65fx58-libxcb-1.17.0/lib'),
legends-of-equestria>           PosixPath('/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/ad2zpdj63hrnl90r01w9573m56gbkrh9-libffi-3.5.2-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/1z031fwbsc8jhmm7i39r6z6m1xn7rbza-libffi-3.5.2/lib'),
legends-of-equestria>           PosixPath('/nix/store/1dax567dy7cf55x25a1ryg6z6hl3lvzw-gettext-0.25.1/lib'),
legends-of-equestria>           PosixPath('/nix/store/yxi1pmrgn8vsrrncz6pdlxhr5lsc3ysr-glibc-iconv-2.40/lib'),
legends-of-equestria>           PosixPath('/nix/store/4c9rdn3nsq3lv44zqsbb865fm174sxx9-glib-2.86.3-bin/lib'),
legends-of-equestria>           PosixPath('/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib'),
legends-of-equestria>           PosixPath('/nix/store/733dh2bc55l8khcnkanmz1f99m77xjm0-cairo-1.18.4/lib'),
legends-of-equestria>           PosixPath('/nix/store/mj79b51k4wb3f9mpig88sdaa99npzzvk-dbus-1.14.10-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/59h4nhpmifmrmn8rr98aq1559rsx3r04-expat-2.7.3-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/sr4cnxyzx24ylxygfk7d81hy4791l8gm-expat-2.7.3/lib'),
legends-of-equestria>           PosixPath('/nix/store/cglbp8zpmbyyvb75ghj6v73n418r9n5n-dbus-1.14.10-lib/lib'),
legends-of-equestria>           PosixPath('/nix/store/6b92wbixhx7dxmia7i3b3gh8kvhygr2v-dbus-1.14.10/lib'),
legends-of-equestria>           PosixPath('/nix/store/nd2qj4saqgbakhdnpl0f543lj9lalyfv-pango-1.57.0-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/ayhcy9p6rshhda432gc1j3nqbhfklpi2-harfbuzz-12.2.0-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/3salm1j8lhcyrkjblp7knj300raadc7g-graphite2-1.3.14-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/7n6bbv5ll4wpjq1kfbch7b16s74my77y-graphite2-1.3.14/lib'),
legends-of-equestria>           PosixPath('/nix/store/40b7x2n2yylv79rgnavw3xk7yp9308jx-harfbuzz-12.2.0/lib'),
legends-of-equestria>           PosixPath('/nix/store/21wibc25j73yapw3si0qbq1cyrv1dyfw-libxft-2.3.9-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/wbnn8hmnfcd7pmk0n18fr7azsqrml1d0-libxft-2.3.9/lib'),
legends-of-equestria>           PosixPath('/nix/store/qn4xlakafmwk72x5dj4bhlgssxim4xf0-pango-1.57.0-bin/lib'),
legends-of-equestria>           PosixPath('/nix/store/7qlq78jh6n35v1xpxyd6c279nbf0r88f-pango-1.57.0/lib'),
legends-of-equestria>           PosixPath('/nix/store/c3q7cp0nbvndl38znhqw3daihnirqj3g-wayland-1.24.0-dev/lib'),
legends-of-equestria>           PosixPath('/nix/store/7m6x6b4ljrkmkbhvbxdcacpraxj49xkj-wayland-1.24.0/lib')],
legends-of-equestria>  'paths': [PosixPath('/nix/store/0cmzhba5nz36rscjq4l44fppsjaynkmp-legends-of-equestria-2025.06.002')],
legends-of-equestria>  'recursive': True,
legends-of-equestria>  'runtime_dependencies': []}
legends-of-equestria> searching for dependencies of /nix/store/0cmzhba5nz36rscjq4l44fppsjaynkmp-legends-of-equestria-2025.06.002/lib/legends-of-equestria/GameAssembly.so
legends-of-equestria>     libgcc_s.so.1 -> found: /nix/store/b7kx9bkjsma9wslr1cg0316m5jy450l8-gcc-15.2.0-libgcc/lib
legends-of-equestria> setting RPATH to: /nix/store/b7kx9bkjsma9wslr1cg0316m5jy450l8-gcc-15.2.0-libgcc/lib
legends-of-equestria> setting interpreter of /nix/store/0cmzhba5nz36rscjq4l44fppsjaynkmp-legends-of-equestria-2025.06.002/lib/legends-of-equestria/LoE.x86_64
legends-of-equestria> searching for dependencies of /nix/store/0cmzhba5nz36rscjq4l44fppsjaynkmp-legends-of-equestria-2025.06.002/lib/legends-of-equestria/LoE.x86_64
legends-of-equestria>     UnityPlayer.so -> found: /nix/store/0cmzhba5nz36rscjq4l44fppsjaynkmp-legends-of-equestria-2025.06.002/lib/legends-of-equestria
legends-of-equestria>     libgcc_s.so.1 -> found: /nix/store/b7kx9bkjsma9wslr1cg0316m5jy450l8-gcc-15.2.0-libgcc/lib
legends-of-equestria> setting RPATH to: /nix/store/0cmzhba5nz36rscjq4l44fppsjaynkmp-legends-of-equestria-2025.06.002/lib/legends-of-equestria:/nix/store/b7kx9bkjsma9wslr1cg0316m5jy450l8-gcc-15.2.0-libgcc/lib
legends-of-equestria> searching for dependencies of /nix/store/0cmzhba5nz36rscjq4l44fppsjaynkmp-legends-of-equestria-2025.06.002/lib/legends-of-equestria/UnityPlayer.so
legends-of-equestria>     libgcc_s.so.1 -> found: /nix/store/b7kx9bkjsma9wslr1cg0316m5jy450l8-gcc-15.2.0-libgcc/lib
legends-of-equestria> setting RPATH to: /nix/store/b7kx9bkjsma9wslr1cg0316m5jy450l8-gcc-15.2.0-libgcc/lib
legends-of-equestria> searching for dependencies of /nix/store/0cmzhba5nz36rscjq4l44fppsjaynkmp-legends-of-equestria-2025.06.002/lib/legends-of-equestria/libdecor-0.so.0
legends-of-equestria>     libwayland-client.so.0 -> found: /nix/store/7m6x6b4ljrkmkbhvbxdcacpraxj49xkj-wayland-1.24.0/lib
legends-of-equestria> setting RPATH to: /nix/store/7m6x6b4ljrkmkbhvbxdcacpraxj49xkj-wayland-1.24.0/lib
legends-of-equestria> searching for dependencies of /nix/store/0cmzhba5nz36rscjq4l44fppsjaynkmp-legends-of-equestria-2025.06.002/lib/legends-of-equestria/libdecor-cairo.so
legends-of-equestria>     libdecor-0.so.0 -> found: /nix/store/0cmzhba5nz36rscjq4l44fppsjaynkmp-legends-of-equestria-2025.06.002/lib/legends-of-equestria
legends-of-equestria>     libwayland-client.so.0 -> found: /nix/store/7m6x6b4ljrkmkbhvbxdcacpraxj49xkj-wayland-1.24.0/lib
legends-of-equestria>     libcairo.so.2 -> found: /nix/store/733dh2bc55l8khcnkanmz1f99m77xjm0-cairo-1.18.4/lib
legends-of-equestria>     libpangocairo-1.0.so.0 -> found: /nix/store/7qlq78jh6n35v1xpxyd6c279nbf0r88f-pango-1.57.0/lib
legends-of-equestria>     libpango-1.0.so.0 -> found: /nix/store/7qlq78jh6n35v1xpxyd6c279nbf0r88f-pango-1.57.0/lib
legends-of-equestria>     libgobject-2.0.so.0 -> found: /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib
legends-of-equestria>     libwayland-cursor.so.0 -> found: /nix/store/7m6x6b4ljrkmkbhvbxdcacpraxj49xkj-wayland-1.24.0/lib
legends-of-equestria>     libdbus-1.so.3 -> found: /nix/store/cglbp8zpmbyyvb75ghj6v73n418r9n5n-dbus-1.14.10-lib/lib
legends-of-equestria> setting RPATH to: /nix/store/0cmzhba5nz36rscjq4l44fppsjaynkmp-legends-of-equestria-2025.06.002/lib/legends-of-equestria:/nix/store/7m6x6b4ljrkmkbhvbxdcacpraxj49xkj-wayland-1.24.0/lib:/nix/store/733dh2bc55l8khcnkanmz1f99m77xjm0-cairo-1.18.4/lib:/nix/store/7qlq78jh6n35v1xpxyd6c279nbf0r88f-pango-1.57.0/lib:/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib:/nix/store/cglbp8zpmbyyvb75ghj6v73n418r9n5n-dbus-1.14.10-lib/lib
legends-of-equestria> searching for dependencies of /nix/store/0cmzhba5nz36rscjq4l44fppsjaynkmp-legends-of-equestria-2025.06.002/lib/legends-of-equestria/LoE_Data/Plugins/discord_game_sdk.so
legends-of-equestria>     libgcc_s.so.1 -> found: /nix/store/b7kx9bkjsma9wslr1cg0316m5jy450l8-gcc-15.2.0-libgcc/lib
legends-of-equestria> setting RPATH to: /nix/store/b7kx9bkjsma9wslr1cg0316m5jy450l8-gcc-15.2.0-libgcc/lib
legends-of-equestria> searching for dependencies of /nix/store/0cmzhba5nz36rscjq4l44fppsjaynkmp-legends-of-equestria-2025.06.002/lib/legends-of-equestria/LoE_Data/Plugins/lib_burst_generated.so
legends-of-equestria> auto-patchelf: 0 dependencies could not be satisfied
legends-of-equestria> making symlink relative: /nix/store/0cmzhba5nz36rscjq4l44fppsjaynkmp-legends-of-equestria-2025.06.002/share/icons/hicolor/128x128/apps/legends-of-equestria.png
```
