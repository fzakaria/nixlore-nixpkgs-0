From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] uutils-coreutils: 0.9.0 -> 0.10.0
Date: Thu, 06 Aug 2026 10:07:26 +0000
Message-ID: <549819.c5203210905@nixpkgs.nixlore.dev>
In-Reply-To: <549819@nixpkgs.nixlore.dev>
References: <549819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549819#issuecomment-5203210905
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549819`
Commit: `f9ce345cedd3887835b27b8ff7fafb1c60fb25fd`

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

  :x: 21 packages failed to build:

- amp-cli
- atuin-desktop
- beam27Packages.livebook
- beam28Packages.livebook
- beam29Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.livebook
- duplicati
- filen-cli
- ghui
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

  :x: 9 packages failed to build:

- amp-cli
- beam27Packages.livebook
- beam28Packages.livebook
- beam29Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.livebook
- duplicati
- ghui

  :white_check_mark: 13 packages built:

- atuin-desktop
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
<pre>copying path &#x27;/nix/store/djyphi3gafbjblrwphysh4bp2lx25xj3-ICU-76142.3.1.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/jq235kyp7j2s6wcrbkrh5whnr42gf2zb-writable-tmpdir-as-home-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/mdzqxip0hb60snf0fp53qcrxnp83s39k-ripgrep-15.1.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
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
Did not find version 0.0.1779094967-g3f6594 in the output of the command /nix/store/3pzbhzkxnf7q992m3ki4j5rcg0rk3m25-amp-cli-0.0.1779094967-g3f6594/bin/amp --version
</pre>

duplicati
<pre>copying path &#x27;/nix/store/9rcnvlwkhab0d6xxw1kj8aq2b72qqpgr-perl5.42.0-SUPER-1.20190531&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/03jxawm0yfr9dm480zyasmnr319d2sm1-runtime.osx-arm64.Microsoft.NETCore.DotNetAppHost-10.0.10&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/fy8344pdzmqkkr8wv1axv6jg2fmfqgkc-sigtool-0.1.3&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/qk9ji9p1hk2fvx4b1nicd1b8h9r43j55-sqlite-net-pcl-1.7.335&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/nw6amjrq2vsczgwcspsj8p052sqkp7j8-perl5.42.0-Test-MockModule-0.177.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/9189822g77vld11p0j6a4cf99ns2dnsy-sqlite-net-pcl-1.9.172&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/874mybylf4gkwhjd68b2hlss6rgj1yxc-dotnet-sdk-10.0.302&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/4kgl6nxn135bcpkssiabcd6fnzvx06x1-perl5.42.0-Archive-Zip-1.68&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/q33cgdi67a6q735l6gzja0wfzcl9n9c6-uplink.NET-2.14.3623&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/ilnlakmjiqc5kks1jrl2jp0aqhrxlaf5-uplink.NET.Linux-2.14.3623&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/sjw6ihcxjddid8n8d8i6sfjlc5rb8dqc-perl5.42.0-strip-nondeterminism-1.14.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/33mykr8q8yxbzmb49cjb05lxcl9gryag-uplink.NET.Mac-2.13.3484&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/117sli7y484h18c4m3nfj3ixcsp0hg0m-uplink.NET.Win-2.14.3623&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/fagvwn8bbiagyqh10z7ywvr5qw6yamk7-xmlstarlet-1.6.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/2nz0amjz0pa563g8ylq6snz6m2kpnhs2-zip-3.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/aycq83lg2sfhz8l88nq52ffyc477rmgf-nuget-package-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/nnbr3qmvr6531y1q7mamnhsibxn2k4sc-icu4c-76.1-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/3a09w7p3n6pij44r68v31g61bzw0s29i-dotnet-aspnetcore-runtime-wrapped-10.0.10&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/7h6r2yak1p0cb2cri2n4nrpdbsr08x1g-dotnet-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/9kp6n4bxb555qsw5vpiq5d6580l84nj4-dotnet-sdk-wrapped-10.0.302&#x27; from &#x27;https://cache.nixos.org&#x27;...</pre>
