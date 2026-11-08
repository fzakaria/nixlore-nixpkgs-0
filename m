From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: slint-lsp
Date: Sun, 08 Nov 2026 19:25:58 +0000
Message-ID: <585065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585065
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

attempt to build `slint-lsp`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/352700803

### Relevant log output

```console
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/dfmr2w0xg4ivisy5q3ys0z1jsvjnay45-slint-lsp-1.18.1.tar.gz
source root is slint-lsp-1.18.1.tar.gz
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/slint-lsp-1.18.1.tar.gz/Cargo.lock and /build/slint-lsp-1.18.1-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 2 --target x86_64-unknown-linux-gnu --offline --profile release
   Compiling proc-macro2 v1.0.107
   Compiling quote v1.0.47
   Compiling unicode-ident v1.0.26
   Compiling cfg-if v1.0.5
   Compiling libc v0.2.189
   Compiling syn v3.0.6
   Compiling syn v2.0.119
   Compiling autocfg v1.5.1
   Compiling bitflags v2.13.2
   Compiling portable-atomic v1.15.0
   Compiling critical-section v1.2.0
   Compiling synstructure v0.14.0
   Compiling zerofrom-derive v0.1.8
   Compiling once_cell v1.21.4
   Compiling log v0.4.34
   Compiling yoke-derive v0.8.3
   Compiling version_check v0.9.5
   Compiling zerovec-derive v0.11.6
   Compiling displaydoc v0.2.7
   Compiling smallvec v1.16.1
   Compiling libm v0.2.16
   Compiling pkg-config v0.3.34
   Compiling rustix v1.1.4
   Compiling linux-raw-sys v0.12.1
   Compiling bytemuck_derive v1.12.1
   Compiling serde_derive v1.0.229
   Compiling stable_deref_trait v1.2.1
   Compiling pin-project-lite v0.2.17
   Compiling bytemuck v1.25.2
   Compiling winnow v1.0.4
   Compiling serde_core v1.0.229
   Compiling libloading v0.8.9
   Compiling equivalent v1.0.2
   Compiling memchr v2.8.3
   Compiling hashbrown v0.17.1
   Compiling indexmap v2.14.2
   Compiling toml_parser v1.1.3+spec-1.1.0
   Compiling toml_datetime v1.1.1+spec-1.1.0
   Compiling toml_writer v1.1.2+spec-1.1.0
   Compiling crossbeam-utils v0.8.23
   Compiling toml_edit v0.25.15+spec-1.1.0
   Compiling proc-macro-crate v3.5.0
   Compiling dlib v0.5.3
   Compiling arrayvec v0.7.8
   Compiling zerofrom v0.1.8
   Compiling num-traits v0.2.19
   Compiling icu_properties_data v2.3.0
   Compiling slab v0.4.12
   Compiling yoke v0.8.3
   Compiling thiserror-impl v2.0.20
   Compiling icu_normalizer_data v2.3.0
   Compiling serde v1.0.229
   Compiling shlex v2.0.1
   Compiling futures-core v0.3.34
   Compiling icu_locale_fallback_data v2.3.0
   Compiling find-msvc-tools v0.1.12
   Compiling cc v1.4.6
   Compiling zerovec v0.11.8
   Compiling writeable v0.6.4
   Compiling futures-io v0.3.34
   Compiling tinystr v0.8.4
   Compiling wayland-sys v0.31.11
   Compiling enumflags2_derive v0.7.12
   Compiling litemap v0.8.3
   Compiling zerocopy v0.8.57
   Compiling foldhash v0.2.0
   Compiling icu_decimal_data v2.3.0
   Compiling icu_locale_core v2.3.0
   Compiling zvariant_utils v4.2.0
   Compiling potential_utf v0.1.6
   Compiling zerotrie v0.2.5
   Compiling memoffset v0.9.1
   Compiling zerocopy-derive v0.8.57
   Compiling thiserror v2.0.20
   Compiling parking v2.2.1
   Compiling icu_provider v2.3.1
   Compiling zvariant_derive v5.15.0
   Compiling wayland-backend v0.3.17
   Compiling heck v0.5.0
   Compiling fastrand v2.5.0
   Compiling simd-adler32 v0.3.10
   Compiling pulldown-cmark v0.13.4
   Compiling unicode-segmentation v1.13.3
   Compiling convert_case v0.10.0
   Compiling polling v3.11.0
   Compiling generic-array v0.14.7
   Compiling scoped-tls v1.0.1
   Compiling downcast-rs v1.2.1
   Compiling float-cmp v0.9.0
   Compiling unicode-xid v0.2.6
   Compiling derive_more-impl v2.1.1
   Compiling strict-num v0.1.1
   Compiling quick-xml v0.41.0
   Compiling wayland-client v0.31.15
   Compiling utf8_iter v1.0.4
   Compiling adler2 v2.0.1
   Compiling arrayref v0.3.9
   Compiling typenum v1.20.1
   Compiling wayland-scanner v0.31.11
   Compiling icu_collections v2.3.0
   Compiling font-types v0.12.5
   Compiling tracing-core v0.1.36
   Compiling errno v0.3.14
   Compiling getrandom v0.2.17
   Compiling cfg_aliases v0.2.2
   Compiling crc32fast v1.5.2
   Compiling rand_core v0.6.4
   Compiling signal-hook-registry v1.4.8
   Compiling read-fonts v0.41.0
   Compiling event-listener v5.4.2
   Compiling enumflags2 v0.7.12
   Compiling zcheapstr v1.1.0
   Compiling concurrent-queue v2.5.0
   Compiling uuid v1.26.1
   Compiling tracing-attributes v0.1.31
   Compiling memmap2 v0.9.11
   Compiling siphasher v1.0.3
   Compiling endi v1.1.1
   Compiling semver v1.0.28
   Compiling rustc_version v0.4.1
   Compiling zvariant v5.15.0
   Compiling tracing v0.1.44
   Compiling event-listener-strategy v0.5.4
   Compiling miniz_oxide v0.9.1
   Compiling futures-lite v2.6.1
   Compiling slotmap v1.1.1
   Compiling getrandom v0.3.4
   Compiling crossbeam-epoch v0.9.21
   Compiling zmij v1.0.23
   Compiling either v1.18.0
   Compiling flate2 v1.1.10
   Compiling icu_properties v2.3.0
   Compiling zbus_names v4.3.4
   Compiling crypto-common v0.1.7
   Compiling strum_macros v0.28.0
   Compiling async-io v2.6.0
   Compiling equator-macro v0.4.2
   Compiling crossbeam-deque v0.8.8
   Compiling khronos_api v3.1.0
   Compiling equator v0.4.2
   Compiling icu_normalizer v2.3.0
   Compiling skrifa v0.44.0
   Compiling miniz_oxide v0.8.9
   Compiling num-integer v0.1.47
   Compiling nom v8.0.0
   Compiling serde_json v1.0.151
   Compiling rayon-core v1.13.0
   Compiling async-task v4.7.1
   Compiling anyhow v1.0.104
   Compiling paste v1.0.15
   Compiling quick-error v2.0.1
   Compiling num-bigint v0.4.8
   Compiling aligned-vec v0.6.4
   Compiling async-channel v2.5.0
   Compiling wayland-protocols v0.32.13
   Compiling fdeflate v0.3.7
   Compiling polycool v0.4.0
   Compiling rgb v0.8.53
   Compiling yeslogic-fontconfig-sys v6.0.1
   Compiling thiserror v1.0.69
   Compiling percent-encoding v2.3.2
   Compiling atomic-waker v1.1.2
   Compiling allocator-api2 v0.2.21
   Compiling weezl v0.1.12
   Compiling xml-rs v0.8.29
   Compiling rustix v0.38.44
   Compiling subtle v2.6.1
   Compiling scopeguard v1.2.0
   Compiling zune-core v0.5.3
   Compiling zune-jpeg v0.5.15
   Compiling gl_generator v0.14.0
   Compiling hashbrown v0.16.1
   Compiling piper v0.2.5
   Compiling kurbo v0.13.1
   Compiling png v0.18.1
   Compiling v_frame v0.3.9
   Compiling async-signal v0.2.14
   Compiling icu_locale_fallback v2.3.0
   Compiling num-rational v0.4.2
   Compiling zbus_xml v5.2.1
   Compiling async-lock v3.4.2
   Compiling fixed_decimal v0.7.2
   Compiling harfrust v0.12.0
   Compiling accesskit v0.24.1
   Compiling tiny-skia-path v0.12.0
   Compiling euclid v0.22.14
   Compiling as-slice v0.2.1
   Compiling thiserror-impl v1.0.69
   Compiling serde_repr v0.1.21
   Compiling built v0.8.1
   Compiling tinyvec v1.13.3
   Compiling futures-sink v0.3.34
   Compiling av-scenechange v0.14.1
   Compiling unicase v2.9.0
   Compiling linux-raw-sys v0.4.15
   Compiling byteorder-lite v0.1.0
   Compiling color_quant v1.1.0
   Compiling rustversion v1.0.23
   Compiling gif v0.14.2
   Compiling image-webp v0.2.4
   Compiling futures-channel v0.3.34
   Compiling fontdb v0.24.0
   Compiling rav1e v0.8.1
   Compiling aligned v0.4.3
   Compiling lyon_geom v1.0.19
   Compiling icu_decimal v2.3.0
   Compiling async-process v2.5.0
   Compiling zbus-lockstep v0.5.2
   Compiling rayon v1.12.0
   Compiling svgtypes v0.16.1
   Compiling blocking v1.7.0
   Compiling wayland-protocols-wlr v0.3.12
   Compiling async-executor v1.14.0
   Compiling zbus_macros v5.19.0
   Compiling async-broadcast v0.7.2
   Compiling field-offset v0.3.6
   Compiling derive_more v2.1.1
   Compiling ordered-stream v0.2.0
   Compiling roxmltree v0.21.1
   Compiling no_std_io2 v0.9.4
   Compiling x11-dl v2.21.0
   Compiling pulp v0.22.3
   Compiling simplecss v0.2.2
   Compiling profiling-procmacros v1.0.18
   Compiling arg_enum_proc_macro v0.3.4
   Compiling async-recursion v1.1.1
   Compiling async-trait v0.1.92
   Compiling futures-macro v0.3.34
   Compiling data-url v0.3.2
   Compiling unicode-bidi v0.3.18
   Compiling futures-task v0.3.34
   Compiling base64 v0.23.1
   Compiling parlance v0.1.0
   Compiling hex v0.4.3
   Compiling icu_segmenter_data v2.3.0
   Compiling xmlwriter v0.1.0
   Compiling linebender_resource_handle v0.1.1
   Compiling pico-args v0.5.0
   Compiling y4m v0.8.0
   Compiling as-raw-xcb-connection v1.0.1
   Compiling imagesize v0.15.0
   Compiling unicode-vo v0.1.0
   Compiling imgref v1.12.3
   Compiling pastey v0.1.1
   Compiling unicode-script v0.5.8
   Compiling htmlparser v0.2.1
   Compiling i-slint-common v1.18.1
   Compiling usvg v0.48.1
   Compiling fontique v0.11.1
   Compiling phf_shared v0.13.1
   Compiling zbus v5.19.0
   Compiling futures-util v0.3.34
   Compiling profiling v1.0.18
   Compiling bitstream-io v4.10.0
   Compiling zbus-lockstep-macros v0.5.2
   Compiling calloop v0.13.0
   Compiling lyon_path v1.0.19
   Compiling tiny-skia v0.12.0
   Compiling av1-grain v0.2.5
   Compiling itertools v0.14.0
   Compiling half v2.7.1
   Compiling num-complex v0.4.6
   Compiling num_enum_derive v0.7.6
   Compiling gethostname v1.1.0
   Compiling raw-cpuid v11.6.0
   Compiling num-derive v0.4.2
   Compiling simd_helpers v0.1.0
   Compiling maybe-rayon v0.1.1
   Compiling pulp-wasm-simd-flag v0.1.1
   Compiling xcursor v0.3.11
   Compiling noop_proc_macro v0.3.0
   Compiling smithay-client-toolkit v0.19.2
   Compiling x11rb-protocol v0.13.2
   Compiling new_debug_unreachable v1.0.6
   Compiling static_assertions v1.1.0
   Compiling xkeysym v0.2.1
   Compiling ttf-parser v0.25.1
   Compiling reborrow v0.5.5
   Compiling cpufeatures v0.2.17
   Compiling cursor-icon v1.2.0
   Compiling wayland-csd-frame v0.3.0
   Compiling x11rb v0.13.2
   Compiling owned_ttf_parser v0.25.1
   Compiling atspi-common v0.13.0
   Compiling phf_generator v0.13.1
   Compiling wayland-cursor v0.31.14
   Compiling resvg v0.48.1
   Compiling calloop-wayland-source v0.3.0
   Compiling loop9 v0.1.5
   Compiling lock_api v0.4.14
   Compiling idna_adapter v1.2.2
   Compiling block-buffer v0.10.4
   Compiling tiny-skia-path v0.11.4
   Compiling zune-inflate v0.2.54
   Compiling avif-serialize v0.8.9
   Compiling ahash v0.8.12
   Compiling const-field-offset-macro v0.2.1
   Compiling itoa v1.0.18
   Compiling zeno v0.3.3
   Compiling bit_field v0.10.3
   Compiling fax v0.2.7
   Compiling pxfm v0.1.30
   Compiling ab_glyph_rasterizer v0.1.10
   Compiling raw-window-handle v0.6.2
   Compiling lebe v0.5.3
   Compiling yazi v0.2.1
   Compiling foldhash v0.1.5
   Compiling hashbrown v0.15.5
   Compiling moxcms v0.8.1
   Compiling swash v0.2.10
   Compiling exr v1.74.2
   Compiling ab_glyph v0.2.32
   Compiling tiff v0.11.3
   Compiling const-field-offset v0.2.1
   Compiling ravif v0.13.0
   Compiling tiny-skia v0.11.4
   Compiling digest v0.10.7
   Compiling idna v1.1.0
   Compiling icu_segmenter v2.3.0
   Compiling phf_macros v0.13.1
   Compiling lyon_extra v1.1.0
   Compiling glutin_glx_sys v0.6.1
   Compiling glutin_egl_sys v0.7.1
   Compiling form_urlencoded v1.2.2
   Compiling strum v0.28.0
   Compiling parley_data v0.11.1
   Compiling winit v0.30.13
   Compiling qoi v0.4.1
   Compiling pin-project-internal v1.1.13
   Compiling vtable-macro v0.5.0
   Compiling fixedbitset v0.5.7
   Compiling parking_lot_core v0.9.12
   Compiling iana-time-zone v0.1.65
   Compiling chrono v0.4.45
   Compiling petgraph v0.8.3
   Compiling vtable v0.5.0
   Compiling pin-project v1.1.13
   Compiling image v0.25.10
   Compiling phf v0.13.1
   Compiling parley v0.11.1
   Compiling url v2.5.8
   Compiling sctk-adwaita v0.10.1
   Compiling i-slint-core-macros v1.18.1
   Compiling atspi-proxies v0.13.0
   Compiling xkbcommon-dl v0.4.2
   Compiling lyon_algorithms v1.0.21
   Compiling accesskit_consumer v0.38.0
   Compiling clru v0.6.3
   Compiling wayland-protocols-plasma v0.3.12
   Compiling taffy v0.10.1
   Compiling itertools v0.15.0
   Compiling glutin v0.32.3
   Compiling tiny-xlib v0.2.5
   Compiling unicode-linebreak v0.1.5
   Compiling sys-locale v0.3.2
   Compiling pin-weak v1.1.0
   Compiling smol_str v0.2.2
   Compiling dpi v0.1.2
   Compiling i-slint-core v1.18.1
   Compiling accesskit_atspi_common v0.19.1
   Compiling atspi v0.29.0
   Compiling tree_magic_mini v3.2.2
   Compiling glutin-winit v0.5.0
   Compiling snafu-derive v0.8.9
   Compiling mio v1.2.3
   Compiling socket2 v0.6.5
   Compiling os_pipe v1.2.3
   Compiling glow v0.18.0
   Compiling unicode-width v0.2.2
   Compiling bytes v1.12.1
   Compiling fnv v1.0.7
   Compiling ctor v0.10.1
   Compiling anstyle v1.0.14
   Compiling rspolib v0.1.2
   Compiling femtovg v0.27.0
   Compiling wl-clipboard-rs v0.9.3
   Compiling snafu v0.8.9
   Compiling parking_lot v0.12.5
   Compiling accesskit_unix v0.22.1
   Compiling futures-executor v0.3.34
   Compiling i-slint-backend-winit v1.18.1
   Compiling countme v3.0.1
   Compiling natord v1.0.9
   Compiling i-slint-compiler v1.18.1
   Compiling hashbrown v0.14.5
   Compiling text-size v1.1.1
   Compiling lazy_static v1.5.0
   Compiling rustc-hash v1.1.0
   Compiling rowan v0.17.0
   Compiling annotate-snippets v0.12.16
   Compiling futures v0.3.34
   Compiling accesskit_winit v0.33.2
   Compiling arboard v3.6.1
   Compiling i-slint-renderer-femtovg v1.18.1
   Compiling softbuffer v0.4.8
   Compiling i-slint-renderer-software v1.18.1
   Compiling webbrowser v1.2.4
   Compiling num_enum v0.7.6
   Compiling i-slint-backend-selector v1.18.1
   Compiling tokio-macros v2.7.2
   Compiling pin-utils v0.1.0
   Compiling inotify-sys v0.1.8
   Compiling smol_str v0.3.2
   Compiling scoped-tls-hkt v0.1.5
   Compiling typed-index-collections v3.3.0
   Compiling by_address v1.2.1
   Compiling spin_on v0.1.1
   Compiling tokio v1.53.1
   Compiling rand_core v0.9.5
   Compiling curve25519-dalek v4.1.3
   Compiling inout v0.1.4
   Compiling ppv-lite86 v0.2.21
   Compiling httparse v1.10.1
   Compiling zeroize v1.9.0
   Compiling cipher v0.4.4
   Compiling rand_chacha v0.9.0
   Compiling hmac v0.12.1
   Compiling universal-hash v0.5.1
   Compiling curve25519-dalek-derive v0.1.1
   Compiling utf8parse v0.2.2
   Compiling same-file v1.0.6
   Compiling opaque-debug v0.3.1
   Compiling getrandom v0.4.3
   Compiling poly1305 v0.8.0
   Compiling walkdir v2.5.0
   Compiling anstyle-parse v1.0.0
   Compiling hkdf v0.12.4
   Compiling inotify v0.11.5
   Compiling rand v0.9.5
   Compiling chacha20 v0.9.1
   Compiling http v1.5.0
   Compiling sha1 v0.10.7
   Compiling sha2 v0.10.9
   Compiling aead v0.5.2
   Compiling tikv-jemalloc-sys v0.7.1+5.3.1-0-g81034ce1f1373e37dc865038e1bc8eeecf559ce8
   Compiling notify-types v2.1.0
   Compiling colorchoice v1.0.5
   Compiling anstyle-query v1.1.5
   Compiling data-encoding v2.11.1
   Compiling option-ext v0.2.0
   Compiling is_terminal_polyfill v1.70.2
   Compiling bitflags v1.3.2
   Compiling regex-syntax v0.8.11
   Compiling utf-8 v0.7.6
   Compiling tungstenite v0.28.0
   Compiling regex-automata v0.4.18
   Compiling lsp-types v0.95.1
   Compiling anstream v1.0.0
   Compiling dirs-sys v0.5.0
   Compiling slint-interpreter v1.18.1
   Compiling notify v8.2.0
error: failed to run custom build command for `tikv-jemalloc-sys v0.7.1+5.3.1-0-g81034ce1f1373e37dc865038e1bc8eeecf559ce8`

Caused by:
  process didn't exit successfully: `/build/slint-lsp-1.18.1.tar.gz/target/release/build/tikv-jemalloc-sys-88143682f65c001a/build-script-build` (exit status: 101)
  --- stdout
  TARGET=x86_64-unknown-linux-gnu
  HOST=x86_64-unknown-linux-gnu
  NUM_JOBS=2
  OUT_DIR="/build/slint-lsp-1.18.1.tar.gz/target/x86_64-unknown-linux-gnu/release/build/tikv-jemalloc-sys-9b13db6234b9899d/out"
  BUILD_DIR="/build/slint-lsp-1.18.1.tar.gz/target/x86_64-unknown-linux-gnu/release/build/tikv-jemalloc-sys-9b13db6234b9899d/out/build"
  SRC_DIR="/build/slint-lsp-1.18.1-vendor/source-registry-0/tikv-jemalloc-sys-0.7.1+5.3.1-0-g81034ce1f1373e37dc865038e1bc8eeecf559ce8"
  cargo:rustc-cfg=prefixed
  cargo:rerun-if-env-changed=X86_64_UNKNOWN_LINUX_GNU_JEMALLOC_OVERRIDE
  cargo:rerun-if-env-changed=JEMALLOC_OVERRIDE
  jemalloc override set

  --- stderr

  thread 'main' (8691) panicked at /build/slint-lsp-1.18.1-vendor/source-registry-0/tikv-jemalloc-sys-0.7.1+5.3.1-0-g81034ce1f1373e37dc865038e1bc8eeecf559ce8/build.rs:135:9:
  Path to `jemalloc` in `JEMALLOC_OVERRIDE=nixpkgs.lh05/use/system/library/lib/libjemalloc` does not exist
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.15-zen1, NixOS, 26.11 (Zokor), 26.11.20261103.1d06008`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/p7yx739q7ips4f9a1a26k509id1kd85i-source`

### Notify maintainers

@xgroleau

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/585065
