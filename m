From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: enable structuredAttrs
Date: Fri, 27 Nov 2026 15:38:38 +0000
Message-ID: <593244.c7222307306@nixpkgs.nixlore.dev>
In-Reply-To: <593244@nixpkgs.nixlore.dev>
References: <593244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593244#issuecomment-7222307306
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[eigenwallet](https://hydra.nixos.org/build/354439277), [insulator2](https://hydra.nixos.org/build/354440011) and [project-graph](https://hydra.nixos.org/build/354441804) fail on hydra as well, gitbutler and samira are marked unfree and therefore aren't built by hydra. samira seems to be https://github.com/NixOS/nixpkgs/pull/537108, gitbutler is likely a known issue in my filesystem setup, the build passed on another machine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593244 --checkout commit`
Commit: `5c3ece524620e42da3b2a34122c4f71ae65c69a1`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- radicle-desktop

  ❌ 5 packages failed to build:

- eigenwallet
- gitbutler
- insulator2
- project-graph
- samira

  ✅ 67 packages built:

- alcom
- arnis
- cargo-tauri
- cc-switch
- catppuccinifier-gui
- cinny-desktop
- chiri
- cyberia
- annot
- deadlock-mod-manager
- deadlock-mod-manager-cef
- clash-verge-rev
- devpod-desktop
- emerald-legacy-launcher-unwrapped
- en-croissant
- dorion
- fedistar
- flightcore
- fluux-messenger
- flying-carpet
- gale
- gg-jj
- firezone-gui-client
- handy
- helixnotes
- iloader
- headphones-toolbox
- inkycap
- kanri
- kide
- lrcget
- kftray
- mediaharbor
- modrinth-app
- modrinth-app-unwrapped
- music-assistant-desktop
- neohtop
- noriskclient-launcher
- noriskclient-launcher-unwrapped
- overlayed
- owmods-gui
- murmure
- pawn-appetit
- portmaster
- quantframe
- proton-authenticator
- ratspeak
- rayburst
- rclone-ui
- readest
- restic-browser
- rquickshare
- sftool-gui
- sone
- rapidraw
- surrealist
- tabularis
- tikz-editor
- treedome
- trgui-ng
- unsloth-desktop
- venator
- wealthfolio
- yaak
- zmk-studio
- emerald-legacy-launcher
- stirling-pdf-desktop

---

Error logs: `x86_64-linux`

eigenwallet
<pre>   Compiling sled v0.34.7
   Compiling ecdsa_fun v0.10.0
   Compiling bdk_electrum v0.23.2
   Compiling zvariant_derive v5.10.0
   Compiling miniscript v9.2.1
   Compiling cxx-build v1.0.194
   Compiling bdk_chain v0.23.3
   Compiling tor-circmgr v0.47.0 (https://github.com/eigenwallet/arti?branch=downgraded_rusqlite_arti_2_7_0#efc49e45)
   Compiling sqlx-macros v0.8.0
error: linking with `/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/cc` failed: exit status: 1
  |
  = note:  &quot;/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/cc&quot; &quot;-Wl,--version-script=/build/source/target/release/deps/rustcV9e4XX/list&quot; &quot;-Wl,--no-undefined-version&quot; &quot;-m64&quot; &quot;/build/source/target/release/deps/rustcV9e4XX/symbols.o&quot; &quot;&lt;8 object files omitted&gt;&quot; &quot;/build/source/target/release/deps/rustcV9e4XX/rmeta.o&quot; &quot;&lt;1 object files omitted&gt;&quot; &quot;-Wl,--as-needed&quot; &quot;-Wl,-Bstatic&quot; &quot;/build/source/target/release/deps/{libsqlx_macros_core-d2676fd302b093c0,libdotenvy-582033f4075cc9af,libhex-c9b453b4a32ffa95,libheck-bac5d7130e30eb99,libsyn-3129025af260e30c,libsqlx_sqlite-5f00516f7a316b47,libfutures_executor-3eca7e9f75be84ff,libflume-9f638f248fdea0a2,libspin-f82dcead3ae54ed4,libserde_urlencoded-e8320b1533cab109,libryu-d2294022eb5a0e1f,libfutures_channel-5b4929f4e3b30f63,libfutures_intrusive-b596d071525ed586,libparking_lot-d09aec3b6d9d0085,libparking_lot_core-f69477d22326ebb5,liblock_api-90ad9489df5625f7,libscopeguard-afa2345b8f0273ae,liblibsqlite3_sys-e769f024016d791a,libatoi-1007a891b25d571a,libsqlx_core-3ee8c8b5d752cf6d,libthiserror-ccd284609eb127ee,libindexmap-8cdc42cc77e27600,libequivalent-ad1c6b9d34356890,libhashbrown-657a4d753da1ca03,libfoldhash-fd5998d96c49d369,libsha2-c51c3c3cb84f1bc3,libcpufeatures-4882414009847d82,libdigest-b4d775918cfeb4bc,libblock_buffer-09b83af92fc00781,libcrypto_common-a6c4e0ff59c15aa1,libgeneric_array-6383416e1a0cd615,libtypenum-9d5ce0695621640f,libsqlformat-0f91320a5eb8bf5f,libunicode_categories-b4a3c7b2410dfec1,libnom-56f5599066190592,libtokio-635a77fded55dab3,libsocket2-566bd2f9473bf793,libmio-aeaa6d0baab740fc,liblibc-a887e149da7bc955,libbytes-2b565bb5030fc6c5,libhashlink-78c159f3bfa605d0,libhashbrown-817cab05b3e3f956,libahash-8b632f5c77382d44,libcfg_if-1329b20599d31da6,libzerocopy-e9a4867336101dd7,liballocator_api2-bfd32c16c9d4a0b4,libchrono-f4f3d2de4d088298,libiana_time_zone-5209f1bc75cf8555,libnum_traits-49104eae750b7d93,libserde_json-19e5319a4fccff19,libitoa-50986247308f6e13,libzmij-e194adeb47bb64d9,liburl-a20765e182e20004,libidna-dd4e24f9166228b8,libutf8_iter-449f0106f285054c,libidna_adapter-7d8ca1136e3d307c,libicu_properties-06cefbce09af59e2,libicu_properties_data-ad2029319652db8c,libicu_normalizer-4552dde8fa67ef27,libsmallvec-6935260e9d32f191,libicu_normalizer_data-f0ef2b654132cca9,libicu_collections-10513dd73d919503,libpotential_utf-26591e42fcf9dbb7,libicu_provider-9afb877adf0047cf,libicu_locale_core-e925d15226c37f1a,libtinystr-9b323b7daa9341ec,liblitemap-4daecb2f24b6e195,libwriteable-65696e1fa84e85f2,libzerovec-dc4173e678d19e44,libzerotrie-7d69f35037108454,libyoke-c56f9a2f790c9ab9,libstable_deref_trait-1bfff80f463fcd0b,libzerofrom-52552fe7b2b1e280,libform_urlencoded-6046974a2fa14bfb,libpercent_encoding-88231a7a514715ae,libtracing-60f517a260195c56,liblog-97ce04ed04f81d73,libtracing_core-36662c6fd9a26981,libcrossbeam_queue-fa582c241dde024e,libcrossbeam_utils-b6915236e568a4c7,libeither-d68e7db4d8c108b3,libserde-b914a6137d6a81bb,libserde_core-48068ba683148314,libevent_listener-b6d3c4bd97675284,libparking-3b017f79a061139b,libfutures_util-a48b425ad45b8f89,libmemchr-1f72663688b18772,libfutures_io-3c0e7f21de7e0531,libslab-59871ae3c4953f07,libpin_project_lite-36a760cce0d6f29a,libfutures_sink-f17f1366bb8e4b2d,libfutures_task-cf2527e265d9d3a4,libfutures_core-4753f61bf20648fa,libonce_cell-e62a7e7e74253917,libquote-7963882d0bc296e6,libproc_macro2-38412e806ba16cef,libunicode_ident-27c6803455f090f0}.rlib&quot; &quot;&lt;sysroot&gt;/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libproc_macro-*,librustc_literal_escaper-*,libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib&quot; &quot;-Wl,-Bdynamic&quot; &quot;-lsqlite3&quot; &quot;-lgcc_s&quot; &quot;-lutil&quot; &quot;-lrt&quot; &quot;-lpthread&quot; &quot;-lm&quot; &quot;-ldl&quot; &quot;-lc&quot; &quot;-L&quot; &quot;/build/source/target/release/deps/rustcV9e4XX/raw-dylibs&quot; &quot;-Wl,--eh-frame-hdr&quot; &quot;-Wl,-z,noexecstack&quot; &quot;-L&quot; &quot;&lt;sysroot&gt;/lib/rustlib/x86_64-unknown-linux-gnu/lib&quot; &quot;-o&quot; &quot;/build/source/target/release/deps/libsqlx_macros-73985bcc149dfbd1.so&quot; &quot;-Wl,--gc-sections&quot; &quot;-shared&quot; &quot;-Wl,-z,relro,-z,now&quot; &quot;-nodefaultlibs&quot;
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: cannot find -lsqlite3: No such file or directory
          collect2: error: ld returned 1 exit status

error: could not compile `sqlx-macros` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>

gitbutler
<pre>test integration::snapshot_history_orders_and_paginates ... ok
test integration::restore_round_trips_workspace_and_ad_hoc_checkouts ... ok
test prepare_snapshot::metadata_free_workspace_marks_legacy_stacks_outside ... ok
test integration::restore_snapshot_with_empty_branch_in_workspace ... ok

failures:

---- integration::snapshot_creation_works_with_unmerged_index stdout ----
Error: Failed to perform IO for object creation for &#x27;/build/.tmphabrjE/invalid-�.txt&#x27;

Caused by:
    Invalid or incomplete multibyte or wide character (os error 84)

failures:
    integration::snapshot_creation_works_with_unmerged_index

test result: FAILED. 27 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.61s

error: test failed, to rerun pass `-p gitbutler-oplog --test oplog`</pre>

insulator2
<pre>75 |         connection.progress_handler(0, None::&lt;fn() -&gt; bool&gt;);
   |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |
   = note: this `Result` may be an `Err` variant, which should be handled
help: use `let _ = ...` to ignore the resulting value
   |
75 |         let _ = connection.progress_handler(0, None::&lt;fn() -&gt; bool&gt;);
   |         +++++++

error: linking with `/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/cc` failed: exit status: 1
  |
  = note:  &quot;/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/cc&quot; &quot;-m64&quot; &quot;&lt;1 object files omitted&gt;&quot; &quot;-Wl,--as-needed&quot; &quot;-Wl,-Bstatic&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/rustcCoN4Ea/{libring-4ce3ab8482b45ad6,librdkafka_sys-5e8f3db8b4e1567d}.rlib&quot; &quot;&lt;sysroot&gt;/lib/rustlib/x86_64-unknown-linux-gnu/lib/libcompiler_builtins-*.rlib&quot; &quot;-Wl,-Bdynamic&quot; &quot;-lsqlite3&quot; &quot;-lz&quot; &quot;-lsasl2&quot; &quot;-lssl&quot; &quot;-lcrypto&quot; &quot;-lgdk-3&quot; &quot;-lpangocairo-1.0&quot; &quot;-lpango-1.0&quot; &quot;-lharfbuzz&quot; &quot;-lgdk_pixbuf-2.0&quot; &quot;-lz&quot; &quot;-lcairo-gobject&quot; &quot;-lcairo&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-ldl&quot; &quot;-lgobject-2.0&quot; &quot;-lwebkit2gtk-4.1&quot; &quot;-lgtk-3&quot; &quot;-lgdk-3&quot; &quot;-lpangocairo-1.0&quot; &quot;-lpango-1.0&quot; &quot;-lharfbuzz&quot; &quot;-lz&quot; &quot;-latk-1.0&quot; &quot;-lcairo-gobject&quot; &quot;-lcairo&quot; &quot;-lgdk_pixbuf-2.0&quot; &quot;-lsoup-3.0&quot; &quot;-lgmodule-2.0&quot; &quot;-lgio-2.0&quot; &quot;-ljavascriptcoregtk-4.1&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-lsoup-3.0&quot; &quot;-lgmodule-2.0&quot; &quot;-lgio-2.0&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-ljavascriptcoregtk-4.1&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-lgtk-3&quot; &quot;-lgdk-3&quot; &quot;-lpangocairo-1.0&quot; &quot;-lpango-1.0&quot; &quot;-lharfbuzz&quot; &quot;-lz&quot; &quot;-latk-1.0&quot; &quot;-lcairo-gobject&quot; &quot;-lcairo&quot; &quot;-lgdk_pixbuf-2.0&quot; &quot;-lgio-2.0&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-latk-1.0&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-lgdk-3&quot; &quot;-lpangocairo-1.0&quot; &quot;-lpango-1.0&quot; &quot;-lharfbuzz&quot; &quot;-lgdk_pixbuf-2.0&quot; &quot;-lz&quot; &quot;-lcairo-gobject&quot; &quot;-lcairo&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-lpango-1.0&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-lharfbuzz&quot; &quot;-lgdk_pixbuf-2.0&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-lgio-2.0&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-lcairo-gobject&quot; &quot;-lcairo&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-lgcc_s&quot; &quot;-lutil&quot; &quot;-lrt&quot; &quot;-lpthread&quot; &quot;-lm&quot; &quot;-ldl&quot; &quot;-lc&quot; &quot;-L&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/rustcCoN4Ea/raw-dylibs&quot; &quot;-Wl,--eh-frame-hdr&quot; &quot;-Wl,-z,noexecstack&quot; &quot;-L&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/rdkafka-sys-6a0c52699844a105/out/lib&quot; &quot;-L&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/ring-1c97abd934e94421/out&quot; &quot;-L&quot; &quot;/nix/store/chbc3fmijyvb0nb60llgvdd9x7m71lm3-zlib-1.4/lib&quot; &quot;-L&quot; &quot;/nix/store/riyapa7ii5bv910nr7gcdb5qz37371zw-openssl-3.5.9/lib&quot; &quot;-L&quot; &quot;/nix/store/k4rwpcyzakl8y8lp5l6ivhd150cxsjp8-cyrus-sasl-2.1.28/lib&quot; &quot;-L&quot; &quot;/nix/store/72hvf71q0vfmbyms50qgf59cnzabawm9-glib-2.90.1/lib&quot; &quot;-L&quot; &quot;/nix/store/jaymx8pwijfnms99ny7qaglbr3grjhnz-at-spi2-core-2.62.1/lib&quot; &quot;-L&quot; &quot;/nix/store/xczxw5b4id054yzma9s89wk0pbc1l28s-cairo-1.18.6/lib&quot; &quot;-L&quot; &quot;/nix/store/6h49cc6j7g6ai94gcf2f8ag7hp1k7z38-gdk-pixbuf-2.44.8/lib&quot; &quot;-L&quot; &quot;/nix/store/hrxfhna48l18gwqvfpq4g6njsdx2rrqx-gtk+3-3.24.52/lib&quot; &quot;-L&quot; &quot;/nix/store/rp06wc3qjpvqc0jh5wxf8av9dxm86z4n-pango-1.58.2/lib&quot; &quot;-L&quot; &quot;/nix/store/0llbv4nbq7pjvwpczincg5lijnqpmmyv-harfbuzz-14.5.1/lib&quot; &quot;-L&quot; &quot;/nix/store/k2pvqiv01d4n2wdygwjvmk7gb89gg5ip-webkitgtk-2.54.3+abi=4.1/lib&quot; &quot;-L&quot; &quot;/nix/store/0ajxhnzhb1hw74m222pxkvrq1i2rdfq1-libsoup-3.8.1/lib&quot; &quot;-L&quot; &quot;&lt;sysroot&gt;/lib/rustlib/x86_64-unknown-linux-gnu/lib&quot; &quot;-o&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/insulator2-513b2b539ffb7c35&quot; &quot;-Wl,--gc-sections&quot; &quot;-pie&quot; &quot;-Wl,-z,relro,-z,now&quot; &quot;-nodefaultlibs&quot;
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: cannot find -lsqlite3: No such file or directory
          collect2: error: ld returned 1 exit status

warning: `insulator2` (bin &quot;insulator2&quot;) generated 3 warnings
error: could not compile `insulator2` (bin &quot;insulator2&quot;) due to 1 previous error; 3 warnings emitted
       Error failed to build app: failed to build app</pre>

project-graph
<pre>Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing tauriInstallHook
Finished tauriInstallHook
Running phase: tauriFixupHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;tauriFixupHook&quot; }
Executing tauriFixupHook
Running phase: gappsWrapperArgsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;gappsWrapperArgsHook&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
Wrapping program &#x27;/nix/store/pglybwl9v3y0vql0kzvkcavx2730pbik-project-graph-3.0.8/bin/project-graph&#x27;
&lt;stdin&gt;: In function &#x27;main&#x27;:
&lt;stdin&gt;:72:6: error: #error --prefix XDG_DATA_DIRS would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled `:`). This is interpreted as &quot;search the current directory&quot; by shells, execvp() and the dynamic linker, see https:</pre>

samira
<pre>   Compiling os_pipe v1.2.2
   Compiling shared_child v1.0.2
   Compiling fallible-streaming-iterator v0.1.9
   Compiling fallible-iterator v0.3.0
   Compiling rusqlite v0.32.1
   Compiling steamworks v0.11.0 (https://github.com/jsnli/steamworks-rs?branch=samira-steamworks-rs#3deaa11f)
   Compiling reqwest v0.12.18
   Compiling webkit2gtk v2.0.1
   Compiling tao v0.33.0
   Compiling muda v0.16.1
error: linking with `/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/cc` failed: exit status: 1
  |
  = note:  &quot;/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/cc&quot; &quot;-m64&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/rustcfsUQdh/symbols.o&quot; &quot;&lt;17 object files omitted&gt;&quot; &quot;-Wl,--as-needed&quot; &quot;-Wl,-Bstatic&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/{libtauri_plugin_shell-682d5f9677ff6cd6,libopen-e503263399fa686b,libpathdiff-4fa1b92b6e48479e,libis_wsl-aa2c5ddf2e12acf9,libis_docker-494e70133fd32f56,libshared_child-db03e17e11ba8930,libos_pipe-d654b16e7a1fbbd3,libreqwest-bde22caef73ce806,librustls_pki_types-ec30e9f240421b0b,libzeroize-d47f37dccb1ad526,libhyper_tls-e810f298624d8bc4,libtokio_native_tls-b2ff6bcdb2d673ec,libserde_urlencoded-9e75a60614ae611d,libencoding_rs-0ac73d833f8cf36c,libtower_http-c1712ea958dd6ede,libiri_string-fdfb96d870209332,libtower-3b4247dc8c8314dc,libsync_wrapper-bc466e386af86ae5,libtower_layer-c9693ddb7e3c0b1a,libnative_tls-5cb09f1d9d43bde9,libopenssl_probe-3749370b9137da43,libopenssl-dd96a1f5d4f4fd8e,libforeign_types-15547880852e95e0,libforeign_types_shared-0ac09818acb00b7c,libopenssl_sys-bd6b3d24ccf95222,libhyper_util-3dae8ac388594da6,libbase64-ade7c9209ee482cd,libipnet-7111176e4c56df63,libtower_service-e27e14f42b8ba306,libhyper-cd55de8b63c61801,libwant-43e8b972ae81bb38,libtry_lock-dab61e953d78bb97,libhttparse-a676be8853c30e4e,libh2-7e67abdc73c4cd25,libtracing-332b9e0115c63e7a,libtracing_core-d58cd932acf68301,libatomic_waker-52b70b60237ce51a,libtokio_util-7828ee6e0193885b,libhttp_body_util-0bc78950e66832e0,libhttp_body-bb9ebe4e2d8072a5,libtauri-7f9d59856d4c8e95,libdirs-915f0d6465c66925,libdirs_sys-173a70581b168562,liboption_ext-755753b6ef5cdf0d,libmime-8908b698704e2654,libgetrandom-ce054aab27642ae2,libtauri_runtime_wry-2dd6fc0734e06057,libwry-0256c077f7d31e07,libwebkit2gtk-f17cfead6c5fce34,libsoup-86af7cbe2464eb7a,libwebkit2gtk_sys-c6016ec3b27ef0d2,libsoup3_sys-6dff436e0d7e9c35,libjavascriptcore-8965378966b50adf,libjavascriptcore_rs_sys-a2f903ff121790f6,libgdkx11-d8064886a8fbfdfc,libtao-efebf4125b5fecd1,libgdk_x11_sys-9b493735097c8b9d,libx11-0f69ad73228dbf26,libgdk_wayland_sys-b49e4ca3b7b8b401,libdlopen2-87095bfacd7b7a61,libx11_dl-31ef9e62e818c5f7,libmuda-98fd21860ded25c3,libkeyboard_types-f99e1b3470e664fc,libunicode_segmentation-73b76852a03244e9,libcrossbeam_channel-2a5b4cf6ba5c7402,libcrossbeam_utils-0e831fc7a648b2ed,libtokio-cc1bade649c98ee9,libsignal_hook_registry-ee0516a12f20b3fa,libsocket2-a99f03dd72c38731,libmio-c893e8049bd38cba,libtauri_runtime-dfc15d1ec667f709,libgtk-142e348151ac2597,libfield_offset-840aa2279ea5b587,libmemoffset-dc55613e6f747b8f,libgdk-15b6fc458d2afb5d,libpango-abca4c5a22d873e5,libgdk_pixbuf-a77ae600958da015,libgio-452ff2d98ab64760,libcairo-8e54f384556f1841,libatk-42eb16f1e6504582,libglib-bc3528c1efe133fc,libfutures_executor-cd23f60cc09b051a,libfutures_util-25f0216955d5ace7,libfutures_io-49e3144c0c1259fe,libslab-3afe0b2f5d40b59f,libpin_project_lite-ce078d969faf275d,libpin_utils-bed44fe856c1323e,libfutures_task-3d79f865572bffe1,libfutures_channel-e75fb37fda067f64,libfutures_sink-49a2f2b5f749d2e4,libfutures_core-dbb75e7b0bf5d371,libgtk_sys-a0c1526df5254558,libatk_sys-a382324dd2f6fe96,libgdk_sys-6153680f1918124e,libpango_sys-c8dbe399ebb2fd3a,libgdk_pixbuf_sys-9024ed06241daaa1,libgio_sys-fcbff4e07545405e,libcairo_sys-7bb12471710c7c94,libgobject_sys-00279e1026949193,libglib_sys-61bc13d83d0bd058,libcookie-b9b53216ce47aaf4,libtime-9fdaf2013d2e1807,libtime_core-a465fb8d617f9e67,libnum_conv-55712b6ada5d4bec,libderanged-8212395162502c5a,libpowerfmt-fcf261fa6f3a3a13,libdpi-11233cac6d2d81c3,libserialize_to_javascript-e8c0cbb53a2db03a,libraw_window_handle-0aa0fa20b2db2c5c,libtauri_utils-0fd08c41bba97792,libdunce-9a46ced0785bb6e2,libinfer-85a54cb674bae1d3,libcfb-9dd19de47fa0472b,libuuid-06f440130aedf1d3,libbrotli-8466a5389d881983,libbrotli_decompressor-5dfe69b567b9a7ed,liballoc_stdlib-e7e50926768dea05,liballoc_no_stdlib-e1bc9c00572b3890,liburlpattern-7822bfbccc88b14d,libunic_ucd_ident-c6dc5f5c38cd86ac,libunic_ucd_version-c9bcdc1313bb5192,libunic_common-becbd1a1a15b2ba7,libunic_char_property-b3b7c0e4ac888bbf,libunic_char_range-2d2dbbc80370bb79,libregex-2fdcd31572f9bcac,libregex_automata-fc48d1e0060b2e08,libaho_corasick-147259fd7187e852,libregex_syntax-121161b3209f3ff9,libglob-e22d2ad928a6071b,libwalkdir-f9cd489a662220bd,libsame_file-6401719ff4e24ff9,libkuchikiki-0cfc3c37f527b9ca,libselectors-3fe2761b24303cc6,libthin_slice-d979359ae49aead3,libservo_arc-4ba438f5b932399e,libnodrop-7e1fc0174f61fe40,libfxhash-4d93dd02b51c29e1,libbyteorder-3b76545356eb9b93,libcssparser-32570588be059d99,libitoa-e6190f8bc599d2ef,libdtoa_short-cbfe77d8846fea4f,libdtoa-95f0820250a670f2,libphf-14f46aafef7b7af3,libphf_shared-e2117862f27d8bc6,libindexmap-81819efcb35074b3,libhashbrown-2cac2343057defae,libmatches-91107d93174912c0,libhtml5ever-3c953e3d46f09e0a,liblog-58919d247e00a137,libmarkup5ever-76c9d0944fdc2840,libstring_cache-fccd439d7fc20be2,libprecomputed_hash-191b48441ccf3654,libparking_lot-d550aa60b7a889c6,libparking_lot_core-84632f920de1d0b2,liblibc-dec3b55ca8381ab4,liblock_api-bb788c1f7e6b69f8,libscopeguard-96f9ba1919f3bbd4,libphf-39b4eaa82c279a2a,libphf_shared-2e5073cb93bee372,libsiphasher-bc4f73f908794a15,libtendril-85d2040deb6249cd,libutf8-3e19fe8c51593356,libfutf-8839bb7988ca4536,libdebug_unreachable-4f35c15faa7fa9b9,libmac-d3f46d403abfcb2a,libjson_patch-162bcdb19a1da671,libjsonptr-d1da114b56bd3b3e,libserde_with-389bac3fb446c549,libserde_json-9db2a1128fe1c054,libmemchr-0e8415f470357768,libryu-db0e677f5c8ef780,libhttp-f6c76093b7dbd81a,libitoa-d87dbe4c834293d4,libbytes-5beeb9aaff6bc985,libfnv-f46c7f05ab7a04af,libphf-8e939193154cd464,libphf_shared-68c434d4304c0428,libsiphasher-ce646d4339b5da42,libtoml-f3c55159c578828a,libtoml_edit-0ea4660aab9e44b2,libserde_spanned-83fef683a525e1da,libindexmap-19c6d361e8f236e9,libequivalent-08707feb18ef94ca,libhashbrown-e958ed8bf4e0458e,libwinnow-072cdcb4e5134d8d,libtoml_write-edde2531f7c5125e,libtoml_datetime-d9daed9955ad597b,libserde_untagged-ec5db09dd1f1b453,liberased_serde-81823c69ada80f3a,libtypeid-5b46064683dce277,liburl-e780a55045b23449,libidna-25f1bafc4f89da6a,libutf8_iter-9a876c1faef83a10,libidna_adapter-ab266c4ae9b1f331,libicu_properties-fbd7f6c8ac2708d1,libicu_properties_data-ac8dd27b6670e103,libicu_normalizer-adcc7d88dbb0b858,libicu_normalizer_data-7957523becdcdf4a,libicu_collections-0c68b69c457cd0b0,libpotential_utf-518e1a45ab363297,libicu_provider-5169c4458ba7344c,libicu_locale_core-d8c08763fb987065,libtinystr-5417e954b57f36fe,liblitemap-baba6ba04634f9d2,libwriteable-6279534093393bd3,libzerovec-185f02185a27d942,libzerotrie-cb1fbc00e28d44d9,libyoke-2f6ced4a7f129adc,libstable_deref_trait-5eba4846b9466b0a,libzerofrom-33e8a5880332743d,libform_urlencoded-507cd1a58f3c5664,libpercent_encoding-616e189926dd9db1,libthiserror-d4ce2c4557597c57,libanyhow-fbda88e4f5a7536d,libsemver-0c3b39862005456e,libsteamworks-f0835ed3e9f559c0,libsteamworks_sys-445820cf49c1f24c,liblazy_static-10efaab529b41f37,libbitflags-c6ea3b6627e458cc,libthiserror-7ee422dcf3c9af81,librusqlite-acb35febc9c4477a,libbitflags-10037e1a6560b9cc,libserde-8500578afb1aa835,libsmallvec-a573f864d1065497,libfallible_streaming_iterator-b9b69bade8549a68,libfallible_iterator-a8b11b7e18be099d,libhashlink-cb6356caa7c43653,libhashbrown-9228f74affe19efe,libahash-501c1bdca628af1d,libonce_cell-6b141286c329b7c2,libcfg_if-af6c7b50c0cddad6,libzerocopy-97c5816c910b5de4,liblibsqlite3_sys-7e3cbe4bdfd2df3d}.rlib&quot; &quot;&lt;sysroot&gt;/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib&quot; &quot;-Wl,-Bdynamic&quot; &quot;-lssl&quot; &quot;-lcrypto&quot; &quot;-lwebkit2gtk-4.1&quot; &quot;-lgtk-3&quot; &quot;-lgdk-3&quot; &quot;-lpangocairo-1.0&quot; &quot;-lpango-1.0&quot; &quot;-lharfbuzz&quot; &quot;-lz&quot; &quot;-latk-1.0&quot; &quot;-lcairo-gobject&quot; &quot;-lcairo&quot; &quot;-lgdk_pixbuf-2.0&quot; &quot;-lsoup-3.0&quot; &quot;-lgmodule-2.0&quot; &quot;-lgio-2.0&quot; &quot;-ljavascriptcoregtk-4.1&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-lsoup-3.0&quot; &quot;-lgmodule-2.0&quot; &quot;-lgio-2.0&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-ljavascriptcoregtk-4.1&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-lgdk-3&quot; &quot;-lpangocairo-1.0&quot; &quot;-lpango-1.0&quot; &quot;-lharfbuzz&quot; &quot;-lgdk_pixbuf-2.0&quot; &quot;-lz&quot; &quot;-lcairo-gobject&quot; &quot;-lcairo&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-ldl&quot; &quot;-lgobject-2.0&quot; &quot;-lgtk-3&quot; &quot;-lgdk-3&quot; &quot;-lpangocairo-1.0&quot; &quot;-lpango-1.0&quot; &quot;-lharfbuzz&quot; &quot;-lz&quot; &quot;-latk-1.0&quot; &quot;-lcairo-gobject&quot; &quot;-lcairo&quot; &quot;-lgdk_pixbuf-2.0&quot; &quot;-lgio-2.0&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-latk-1.0&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-lgdk-3&quot; &quot;-lpangocairo-1.0&quot; &quot;-lpango-1.0&quot; &quot;-lharfbuzz&quot; &quot;-lgdk_pixbuf-2.0&quot; &quot;-lz&quot; &quot;-lcairo-gobject&quot; &quot;-lcairo&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-lpango-1.0&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-lharfbuzz&quot; &quot;-lgdk_pixbuf-2.0&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-lgio-2.0&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-lcairo-gobject&quot; &quot;-lcairo&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-lgobject-2.0&quot; &quot;-lglib-2.0&quot; &quot;-lsteam_api&quot; &quot;-lsqlite3&quot; &quot;-lgcc_s&quot; &quot;-lutil&quot; &quot;-lrt&quot; &quot;-lpthread&quot; &quot;-lm&quot; &quot;-ldl&quot; &quot;-lc&quot; &quot;-L&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/rustcfsUQdh/raw-dylibs&quot; &quot;-Wl,--eh-frame-hdr&quot; &quot;-Wl,-z,noexecstack&quot; &quot;-L&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/steamworks-sys-30c2c8acd07bdb1e/out&quot; &quot;-L&quot; &quot;/nix/store/riyapa7ii5bv910nr7gcdb5qz37371zw-openssl-3.5.9/lib&quot; &quot;-L&quot; &quot;/nix/store/72hvf71q0vfmbyms50qgf59cnzabawm9-glib-2.90.1/lib&quot; &quot;-L&quot; &quot;/nix/store/jaymx8pwijfnms99ny7qaglbr3grjhnz-at-spi2-core-2.62.1/lib&quot; &quot;-L&quot; &quot;/nix/store/xczxw5b4id054yzma9s89wk0pbc1l28s-cairo-1.18.6/lib&quot; &quot;-L&quot; &quot;/nix/store/6h49cc6j7g6ai94gcf2f8ag7hp1k7z38-gdk-pixbuf-2.44.8/lib&quot; &quot;-L&quot; &quot;/nix/store/chbc3fmijyvb0nb60llgvdd9x7m71lm3-zlib-1.4/lib&quot; &quot;-L&quot; &quot;/nix/store/rp06wc3qjpvqc0jh5wxf8av9dxm86z4n-pango-1.58.2/lib&quot; &quot;-L&quot; &quot;/nix/store/0llbv4nbq7pjvwpczincg5lijnqpmmyv-harfbuzz-14.5.1/lib&quot; &quot;-L&quot; &quot;/nix/store/hrxfhna48l18gwqvfpq4g6njsdx2rrqx-gtk+3-3.24.52/lib&quot; &quot;-L&quot; &quot;/nix/store/k2pvqiv01d4n2wdygwjvmk7gb89gg5ip-webkitgtk-2.54.3+abi=4.1/lib&quot; &quot;-L&quot; &quot;/nix/store/0ajxhnzhb1hw74m222pxkvrq1i2rdfq1-libsoup-3.8.1/lib&quot; &quot;-L&quot; &quot;&lt;sysroot&gt;/lib/rustlib/x86_64-unknown-linux-gnu/lib&quot; &quot;-o&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/samira-bfcba91e122c0376&quot; &quot;-Wl,--gc-sections&quot; &quot;-pie&quot; &quot;-Wl,-z,relro,-z,now&quot; &quot;-Wl,-O1&quot; &quot;-nodefaultlibs&quot;
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: cannot find -lsqlite3: No such file or directory
          collect2: error: ld returned 1 exit status

error: could not compile `samira` (bin &quot;samira&quot;) due to 1 previous error
       Error failed to build app: failed to build app</pre>
