From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_28: 2.28.4 -> 2.28.5
Date: Tue, 02 Sep 2025 21:15:15 +0000
Message-ID: <439645.c3246811814@nixpkgs.nixlore.dev>
In-Reply-To: <439645@nixpkgs.nixlore.dev>
References: <439645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439645#issuecomment-3246811814
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439645`
Commit: `a75061e57747d6aaf4b7c81940656c24a60d2b0d`

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 6 packages failed to build:

- kcl
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man
- sus-compiler

  :white_check_mark: 142 packages built:

- appvm
- attic-client
- bower2nix
- bundix
- cabal2nix
- cached-nix-shell
- cachix (cachix.bin, cachix.doc)
- colmena
- comma
- common-updater-scripts
- crate2nix
- crush
- darwin.linux-builder (darwin.linux-builder-x86_64)
- devenv
- dub-to-nix
- dydisnix
- gcalcli
- gcalcli.dist
- gclient2nix
- haskellPackages.cabal2nix-unstable
- haskellPackages.cachix
- haskellPackages.cachix.bin
- haskellPackages.cachix.doc
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-agent.doc
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cli.doc
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-expr.doc
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.hercules-ci-cnix-store.doc
- haskellPackages.niv
- haskellPackages.niv.bin
- haskellPackages.niv.data
- haskellPackages.niv.doc
- haskellPackages.nix-paths
- haskellPackages.nix-paths.doc
- haskellPackages.nix-serve-ng
- haskellPackages.nix-serve-ng.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- hci
- hercules-ci-agent
- home-manager
- libnixxml
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- lux-cli
- mdwatch
- nil
- nim_lk
- niv (niv.bin, niv.data)
- nix (nixVersions.nix_2_28, nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-du
- nix-forecast
- nix-index
- nix-init
- nix-pin
- nix-prefetch
- nix-prefetch-docker
- nix-prefetch-github (python313Packages.nix-prefetch-github)
- nix-prefetch-github.dist (python313Packages.nix-prefetch-github.dist)
- nix-prefetch-github.man (python313Packages.nix-prefetch-github.man)
- nix-required-mounts
- nix-required-mounts.dist
- nix-serve-ng
- nix-template
- nix-update
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix-web
- nix.dev (nixVersions.nix_2_28.dev, nixVersions.stable.dev)
- nix.doc (nixVersions.nix_2_28.doc, nixVersions.stable.doc)
- nix.man (nixVersions.nix_2_28.man, nixVersions.stable.man)
- nixci
- nixd
- nixos-anywhere
- nixos-generators
- nixos-option
- nixos-rebuild
- nixos-rebuild-ng
- nixos-rebuild-ng.dist
- nixos-shell
- nixpkgs-hammering
- nixpkgs-manual
- nixpkgs-review
- nixpkgs-review.dist
- nixpkgs-reviewFull
- nixpkgs-reviewFull.dist
- nixt
- nixt.dev
- nixtract
- node2nix (nodePackages.node2nix)
- nodePackages_latest.node2nix
- nps
- nuget-to-json
- nurl
- nvfetcher
- omnix
- python312Packages.nix-kernel
- python312Packages.nix-kernel.dist
- python312Packages.nix-prefetch-github
- python312Packages.nix-prefetch-github.dist
- python312Packages.nix-prefetch-github.man
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- ragenix
- sbomnix
- sbomnix.dist
- swiftpm2nix (swiftPackages.swiftpm2nix)
- terranix
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- wp4nix
- zon2nix

---

Error logs: `x86_64-darwin`

nixStatic
<pre>    libdir                         : /nix/store/b7x92mp2wh668c0dzhdgfg5bh1gmncqk-nix-static-x86_64-apple-darwin-2.28.5/lib
    libexecdir                     : /nix/store/b7x92mp2wh668c0dzhdgfg5bh1gmncqk-nix-static-x86_64-apple-darwin-2.28.5/libexec
    libstore:embedded-sandbox-shell: false
    libstore:localstatedir         : /nix/var
    libstore:seccomp-sandboxing    : disabled
    libstore:store-dir             : /nix/store
    libstore:sysconfdir            : /etc
    libutil:cpuid                  : enabled
    localedir                      : /nix/store/b7x92mp2wh668c0dzhdgfg5bh1gmncqk-nix-static-x86_64-apple-darwin-2.28.5/share/locale
    mandir                         : /nix/store/333362xjshhxhs3x4wz08j5g0rnn3xw2-nix-static-x86_64-apple-darwin-2.28.5-man/share/man
    prefix                         : /nix/store/b7x92mp2wh668c0dzhdgfg5bh1gmncqk-nix-static-x86_64-apple-darwin-2.28.5
    sbindir                        : /nix/store/b7x92mp2wh668c0dzhdgfg5bh1gmncqk-nix-static-x86_64-apple-darwin-2.28.5/sbin
    unit-tests                     : true
    wrap_mode                      : nodownload

Found ninja-1.13.1 at /nix/store/q4cgrciphni25lpfjvl4vf2w7w3161wd-ninja-1.13.1/bin/ninja

ERROR: clang does not know how to do prelinking.

A full log can be found at /nix/var/nix/builds/nix-build-nix-static-x86_64-apple-darwin-2.28.5.drv-4798-1160177508/source/build/meson-logs/meson-log.txt</pre>

sus-compiler
<pre>   |
24 | pub fn wire_name_self_latency(wire: &amp;RealWire, use_latency: bool) -&gt; Cow&lt;&#x27;_, str&gt; {
   |                                                                          +++

warning: hiding a lifetime that&#x27;s elided elsewhere is confusing
   --&gt; src/codegen/system_verilog.rs:574:34
    |
574 |     fn inline_constant_to_string(&amp;self) -&gt; Cow&lt;str&gt; {
    |                                  ^^^^^     -------- the same lifetime is hidden here
    |                                  |
    |                                  the lifetime is elided here
    |
    = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
help: use `&#x27;_` for type paths
    |
574 |     fn inline_constant_to_string(&amp;self) -&gt; Cow&lt;&#x27;_, str&gt; {
    |                                                +++

warning: `sus_compiler` (bin &quot;sus_compiler&quot;) generated 4 warnings
error: could not compile `sus_compiler` (bin &quot;sus_compiler&quot;) due to 1 previous error; 4 warnings emitted</pre>
