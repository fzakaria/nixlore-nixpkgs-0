From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] uutils-coreutils: 0.10.0 -> 0.11.0
Date: Tue, 01 Sep 2026 10:50:32 +0000
Message-ID: <558732.c5492805618@nixpkgs.nixlore.dev>
In-Reply-To: <558732@nixpkgs.nixlore.dev>
References: <558732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558732#issuecomment-5492805618
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 558732`
Commit: `2e5e997a268732077d4affc74fc3c99abfebf876`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- t3code

  :x: 3 packages failed to build:

- amp-cli
- duplicati
- ghui

  :white_check_mark: 18 packages built:

- atuin-desktop
- beam27Packages.livebook
- beam28Packages.livebook
- beam29Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.livebook
- filen-cli
- gitlab-duo
- gowebly
- jxscout
- models-dev
- mystmd
- opencode
- opencode-desktop
- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- t3code

  :x: 3 packages failed to build:

- amp-cli
- duplicati
- ghui

  :white_check_mark: 19 packages built:

- atuin-desktop
- beam27Packages.livebook
- beam28Packages.livebook
- beam29Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.livebook
- bun
- filen-cli
- gitlab-duo
- gowebly
- jxscout
- models-dev
- mystmd
- opencode
- opencode-desktop
- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix

---

amp-cli
<pre>copying path &#x27;/nix/store/mds6izj8xm25bgba262crdk0m0vkza0s-ICU-76142.3.1.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/jkzrjs5pj8yj1ahm1vsy5jwkqijclsk2-ripgrep-15.1.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
Using versionCheckHook
Running phase: patchPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: installCheckPhase
Executing versionCheckPhase
Did not find version 0.0.1779094967-g3f6594 in the output of the command /nix/store/h5vxpr4wrya7rizqxc8zvl2j02h2macs-amp-cli-0.0.1779094967-g3f6594/bin/amp --version
warn: CPU lacks AVX support, strange crashes may occur. Reinstall Bun or use *-baseline build:
  https://github.com/oven-sh/bun/releases/download/bun-v1.3.14/bun-darwin-x64-baseline.zip</pre>

duplicati
<pre>copying path &#x27;/nix/store/k5m8xv5xlykkr089rjxsfhf2if1z6mmr-sqlite-net-pcl-1.9.172&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/kkjm0v8j1xqyx3p7nbzy3l4217l4752h-uplink.NET-2.14.3623&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/j25xa6cfyp22vbgcdbz8lw2aji8i5kpk-perl5.42.0-SUPER-1.20190531&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/h6nggw7afpbw28n0vlq2jw8w3qb621wr-uplink.NET.Linux-2.14.3623&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/wb81gkl3rcs0zghmqmwdfdslamvcgirg-sign-apphost.proj&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/cidch5vjb5vg243m0agfblnfirk1fl1d-uplink.NET.Mac-2.13.3484&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/s6jgaiwm81shz7pjm61wbgd66d3j0hh7-uplink.NET.Win-2.14.3623&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/c1wr6w9h6hxl7wlsp27iq5h9ksmdc92m-which-2.23&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/77bgl6as249ccmp64n5fqsm3wyp892dq-xmlstarlet-1.6.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/rdj1mnpgywdszmgc1pz66b8cagbslkjz-zip-3.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/lkvvz5ly86nirh8jg0qmv90fy0xyhhgr-perl5.42.0-Test-MockModule-0.177.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/bdagv2cv4vg5qqr41vg66jmmm0x358y1-perl5.42.0-Archive-Zip-1.68&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/kyqv89qk68wziv89yqvrj71wvgicf4hx-perl5.42.0-strip-nondeterminism-1.14.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/3d8mw5y25bf4h0bvysfka7gq63mwwhag-nuget-package-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/zaqaqz2bqysp5jda9pl7ifl80a50g88n-extra.targets&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/1s1gvk8sh5r98jbwimlrpi4z1iqh29pp-icu4c-76.1-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/3613v1ck2b3j4f78f9r7aca0pa258qnv-dotnet-sdk-10.0.400&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/9gvns0xw9ns77k05vvj9hmfqjjchdb8w-aspnetcore-runtime-wrapped-10.0.11&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/gxvi5xmbmnbzl340l8xmgd8355afkrwj-dotnet-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/66ayv83pl8hcqd2i047xa4x3iwlsbv8p-dotnet-sdk-wrapped-10.0.400&#x27; from &#x27;https://cache.nixos.org&#x27;...</pre>

---

amp-cli
<pre>copying path &#x27;/nix/store/5a7cgxqwqpvabxzvyfl9ikk8wq1xmzy5-ICU-76142.3.1.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/idrnk8nhiym6q8d18n99rpi9s4pmwkqh-writable-tmpdir-as-home-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/dqmpnp53ykqnp63j9cvcg406zyy5yyzz-make-shell-wrapper-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/hvvkqshirg16hdyq89h9qlacbvf20k8k-ripgrep-15.1.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
Using versionCheckHook
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: installCheckPhase
Executing versionCheckPhase
Did not find version 0.0.1779094967-g3f6594 in the output of the command /nix/store/bl20vxmgbsqw1a3mkra5q0cg8d0150in-amp-cli-0.0.1779094967-g3f6594/bin/amp --version
</pre>

duplicati
<pre>copying path &#x27;/nix/store/33igl99l5zk4yib24bh3krdsmy5q183m-runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost-10.0.11&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/ynyy7bmaf621fz88b4cfchkin3g3j24j-sigtool-0.1.3&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/zb59hrp5x3gasppqkwkzdrd6d9riqndq-sqlite-net-pcl-1.7.335&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/g70l2nc372slx51dzmaks1bdrzvggcz2-sqlite-net-pcl-1.9.172&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/mv42zbdyy5szj8zhmsfpw78kvga9sy7x-perl5.42.0-Test-MockModule-0.177.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/jan2hyrdqlxxgzb2h686p57ri4058aj4-uplink.NET-2.14.3623&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/5d7893pfjvwiki8cmj4id6s6h8mgikrv-dotnet-sdk-10.0.400&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/pvchhzjb43fq3vdhcp64fvfpcjjvb69v-uplink.NET.Linux-2.14.3623&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/jlc4srb3bnbk216r5p7w8fsjlivn4in1-uplink.NET.Mac-2.13.3484&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/9zkq36km8jwd285xj4nh5zfh4m99a36f-perl5.42.0-Archive-Zip-1.68&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/8185qrwq3c28dkxg70pzb9vv1lc2nw0s-uplink.NET.Win-2.14.3623&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/74jd39v9smy8jhxw75mrcbfzq5ld8pj0-which-2.23&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/7jpbp6qhxcvw2vzdhkgdsy9srkb9hjfv-perl5.42.0-strip-nondeterminism-1.14.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/llyr2383sqlaszmlcszw9kbqw9rzb46l-xmlstarlet-1.6.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/iw20znxr7rpm7a8qmpfm122z0kn1brsr-zip-3.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/4nzb302fk427mc5pq6i86hhb7fd6g372-nuget-package-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/58i0mglazgabblydzi0jwbhsszvx03p1-icu4c-76.1-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/9sqhcmmnnx17x82hakx81cm9xhk35al3-dotnet-aspnetcore-runtime-wrapped-10.0.11&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/1xcc40nfjg6c997yyzdrim5izviijxwz-dotnet-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/l33h15mfn8cpzyajfasbj226wlh07yvq-dotnet-sdk-wrapped-10.0.400&#x27; from &#x27;https://cache.nixos.org&#x27;...</pre>
