From: "demo-err" <demo-err@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zed-editor
Date: Mon, 12 Jan 2026 17:34:37 +0000
Message-ID: <479036.c3739697107@nixpkgs.nixlore.dev>
In-Reply-To: <479036@nixpkgs.nixlore.dev>
References: <479036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479036#issuecomment-3739697107
X-GitHub-Login: demo-err
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**This machine only has 16GB RAM. I guess I'll just switch zed with something else forever.**





```
[demo@nixos ~]$ nh os boot -u
> Updating all flake inputs
> Building NixOS configuration
these 18 derivations will be built:
  /nix/store/p5l94zz05ljdzmiigk4q3kh3h91xcfw4-zed-editor-0.218.6.drv
  /nix/store/2x3643935dcn0p8wp2qsp0c9cynskrpw-system-path.drv
  /nix/store/38kkfyyjkfwkva5vq24iz03sh4njr4a2-zed-editor-0.218.6_fish-completions.drv
  /nix/store/4g8liz623ywbkwbql11yr0xa272rp465-man-paths.drv
  /nix/store/4nx3282y3b9gcl14dsdfr6gmqg90qy7a-unit-accounts-daemon.service.drv
  /nix/store/nc9szb3wd99gxk6r1kzj295r4dfkhv55-X-Restart-Triggers-polkit.drv
  /nix/store/8r1p8vw7gn66wz0n4bdhl1hp1zlg9azb-unit-polkit.service.drv
  /nix/store/amylmh4d69pbpvwx5ab8cv8cil6r59s7-dbus-1.drv
  /nix/store/q6m10s888rn106afm5xcshs6iwc5z9wm-X-Restart-Triggers-dbus.drv
  /nix/store/ik62qx159f07r2fsaxjc750m58pvjkgf-unit-dbus.service.drv
  /nix/store/7n28y32di9zbk4h0c3i370dgsylgsz3v-system-units.drv
  /nix/store/d0z66qvi5ihq1r3yn3q4m6807kd63sfs-unit-dbus.service.drv
  /nix/store/x0adsf5hyg7nb3jwpc72fwhs74fpaqpy-man-cache.drv
  /nix/store/kd927yw1ixxfm3gx093q1qrcb23b55r1-etc-man_db.conf.drv
  /nix/store/v3bjjnrpb23xs2y97szybc6x6nyvnd6b-system_fish-completions.drv
  /nix/store/x4ycdpmqlw9zvcz5wrcj21axfs2q4vph-user-units.drv
  /nix/store/jrj1v06sm91b0bc70hw0h8r1bkk3hldf-etc.drv
  /nix/store/xi9h9yjfh2ny432rr1dkm73q6225kjig-nixos-system-nix-25.11.20260110.d030887.drv
zed-editor> building '/nix/store/p5l94zz05ljdzmiigk4q3kh3h91xcfw4-zed-editor-0.218.6.drv'
zed-editor> Using versionCheckHook
zed-editor> Running phase: unpackPhase
zed-editor> unpacking source archive /nix/store/yzl8mvnikj361mnrx8ig89c6pcjh0rrc-source
zed-editor> source root is source
zed-editor> Executing cargoSetupPostUnpackHook
zed-editor> Finished cargoSetupPostUnpackHook
zed-editor> unpackPhase completed in 44 seconds
zed-editor> Running phase: patchPhase
zed-editor> Executing cargoSetupPostPatchHook
zed-editor> Validating consistency between /build/source/Cargo.lock and /build/zed-editor-0.218.6-vendor/Cargo.lock
zed-editor> Finished cargoSetupPostPatchHook
zed-editor> Running phase: updateAutotoolsGnuConfigScriptsPhase
zed-editor> Running phase: configurePhase
zed-editor> Running phase: buildPhase
zed-editor> Executing cargoBuildHook
zed-editor> cargo-about@0.8.2 is already installed.
zed-editor> Generating cargo licenses
zed-editor> + cargo about generate -c script/licenses/zed-licenses.toml script/licenses/template.md.hbs
zed-editor> + set +x
zed-editor> generate-licenses completed. See /build/source/assets/licenses.md
zed-editor> cargoBuildHook flags: -j 12 --target x86_64-unknown-linux-gnu --offline --profile release --package=zed --package=cli --package=remote_server
zed-editor>    Compiling quote v1.0.41
zed-editor>    Compiling proc-macro2 v1.0.101
zed-editor>    Compiling unicode-ident v1.0.19
zed-editor>    Compiling libc v0.2.177
zed-editor>    Compiling serde_core v1.0.228
zed-editor>    Compiling serde v1.0.228
zed-editor>    Compiling cfg-if v1.0.4
zed-editor>    Compiling typeid v1.0.3
zed-editor>    Compiling erased-serde v0.4.8
zed-editor>    Compiling shlex v1.3.0
zed-editor>    Compiling find-msvc-tools v0.1.5
zed-editor>    Compiling autocfg v1.5.0
zed-editor>    Compiling memchr v2.7.6
zed-editor>    Compiling once_cell v1.21.3
zed-editor>    Compiling version_check v0.9.5
zed-editor>    Compiling libm v0.2.15
zed-editor>    Compiling scopeguard v1.2.0
zed-editor>    Compiling allocator-api2 v0.2.21
zed-editor>    Compiling lock_api v0.4.14
zed-editor>    Compiling equivalent v1.0.2
zed-editor>    Compiling foldhash v0.2.0
zed-editor>    Compiling pin-project-lite v0.2.16
zed-editor>    Compiling itoa v1.0.15
zed-editor>    Compiling num-traits v0.2.19
zed-editor>    Compiling hashbrown v0.16.1
zed-editor>    Compiling syn v2.0.106
zed-editor>    Compiling getrandom v0.3.4
zed-editor>    Compiling typenum v1.19.0
zed-editor>    Compiling generic-array v0.14.7
zed-editor>    Compiling futures-core v0.3.31
zed-editor>    Compiling serde_json v1.0.145
zed-editor>    Compiling ryu v1.0.20
zed-editor>    Compiling rustix v1.1.2
zed-editor>    Compiling linux-raw-sys v0.11.0
zed-editor>    Compiling zerocopy v0.8.27
zed-editor>    Compiling crossbeam-utils v0.8.21
zed-editor>    Compiling anyhow v1.0.100
zed-editor>    Compiling jobserver v0.1.34
zed-editor>    Compiling getrandom v0.2.16
zed-editor>    Compiling cc v1.2.49
zed-editor>    Compiling futures-io v0.3.31
zed-editor>    Compiling rand_core v0.6.4
zed-editor>    Compiling slab v0.4.11
zed-editor>    Compiling parking_lot_core v0.9.12
zed-editor>    Compiling subtle v2.6.1
zed-editor>    Compiling signal-hook-registry v1.4.6
zed-editor>    Compiling indexmap v2.11.4
zed-editor>    Compiling bytes v1.10.1
zed-editor>    Compiling futures-sink v0.3.31
zed-editor>    Compiling either v1.15.0
zed-editor>    Compiling const-oid v0.9.6
zed-editor>    Compiling pin-utils v0.1.0
zed-editor>    Compiling futures-channel v0.3.31
zed-editor>    Compiling crc32fast v1.5.0
zed-editor>    Compiling pkg-config v0.3.32
zed-editor>    Compiling futures-task v0.3.31
zed-editor>    Compiling heck v0.5.0
zed-editor>    Compiling cpufeatures v0.2.17
zed-editor>    Compiling thiserror v2.0.17
zed-editor>    Compiling aho-corasick v1.1.3
zed-editor>    Compiling regex-syntax v0.8.8
zed-editor>    Compiling tracing-core v0.1.35
zed-editor>    Compiling stable_deref_trait v1.2.1
zed-editor>    Compiling spin v0.9.8
zed-editor>    Compiling crypto-common v0.1.6
zed-editor>    Compiling block-buffer v0.10.4
zed-editor>    Compiling fnv v1.0.7
zed-editor>    Compiling atomic-waker v1.1.2
zed-editor>    Compiling digest v0.10.7
zed-editor>    Compiling lazy_static v1.5.0
zed-editor>    Compiling fastrand v2.3.0
zed-editor>    Compiling bitflags v2.9.4
zed-editor>    Compiling http v1.3.1
zed-editor>    Compiling sha2 v0.10.9
zed-editor>    Compiling synstructure v0.13.2
zed-editor>    Compiling num-integer v0.1.46
zed-editor>    Compiling crossbeam-epoch v0.9.18
zed-editor>    Compiling icu_properties_data v2.0.1
zed-editor>    Compiling cfg_aliases v0.2.1
zed-editor>    Compiling icu_normalizer_data v2.0.0
zed-editor>    Compiling parking v2.2.1
zed-editor>    Compiling thiserror v1.0.69
zed-editor>    Compiling crossbeam-deque v0.8.6
zed-editor>    Compiling percent-encoding v2.3.2
zed-editor>    Compiling rand_core v0.9.3
zed-editor>    Compiling concurrent-queue v2.5.0
zed-editor>    Compiling async-io v2.6.0
zed-editor>    Compiling regex-automata v0.4.13
zed-editor>    Compiling rayon-core v1.13.0
zed-editor>    Compiling event-listener v5.4.1
zed-editor>    Compiling form_urlencoded v1.2.2
zed-editor>    Compiling http-body v1.0.1
zed-editor>    Compiling event-listener-strategy v0.5.4
zed-editor>    Compiling futures-lite v2.6.1
zed-editor>    Compiling termcolor v1.4.1
zed-editor>    Compiling crunchy v0.2.4
zed-editor>    Compiling writeable v0.6.1
zed-editor>    Compiling litemap v0.8.0
zed-editor>    Compiling rayon v1.11.0
zed-editor>    Compiling serde_derive v1.0.228
zed-editor>    Compiling zerocopy-derive v0.8.27
zed-editor>    Compiling futures-macro v0.3.31
zed-editor>    Compiling bytemuck_derive v1.10.2
zed-editor>    Compiling zerofrom-derive v0.1.6
zed-editor>    Compiling thiserror-impl v2.0.17
zed-editor>    Compiling yoke-derive v0.8.0
zed-editor>    Compiling displaydoc v0.2.5
zed-editor>    Compiling futures-util v0.3.31
zed-editor>    Compiling bytemuck v1.24.0
zed-editor>    Compiling zerovec-derive v0.11.1
zed-editor>    Compiling tracing-attributes v0.1.31
zed-editor>    Compiling zeroize_derive v1.4.2
zed-editor>    Compiling thiserror-impl v1.0.69
zed-editor>    Compiling regex v1.12.2
zed-editor>    Compiling zerofrom v0.1.6
zed-editor>    Compiling yoke v0.8.0
zed-editor>    Compiling zerotrie v0.2.2
zed-editor>    Compiling zeroize v1.8.2
zed-editor>    Compiling encoding_rs v0.8.35
zed-editor>    Compiling async-task v4.7.1
zed-editor>    Compiling tiny-keccak v2.0.2
zed-editor>    Compiling zerovec v0.11.4
zed-editor>    Compiling ref-cast v1.0.25
zed-editor>    Compiling semver v1.0.27
zed-editor>    Compiling async-channel v2.5.0
zed-editor>    Compiling simd-adler32 v0.3.7
zed-editor>    Compiling const-random-macro v0.1.16
zed-editor>    Compiling ppv-lite86 v0.2.21
zed-editor>    Compiling ref-cast-impl v1.0.25
zed-editor>    Compiling piper v0.2.4
zed-editor>    Compiling ahash v0.8.12
zed-editor>    Compiling paste v1.0.15
zed-editor>    Compiling bitflags v1.3.2
zed-editor>    Compiling const-random v0.1.18
zed-editor>    Compiling rand_chacha v0.9.0
zed-editor>    Compiling tinystr v0.8.1
zed-editor>    Compiling serde_fmt v1.0.3
zed-editor>    Compiling potential_utf v0.1.3
zed-editor>    Compiling blocking v1.6.2
zed-editor>    Compiling smallvec v1.15.1
zed-editor>    Compiling arrayvec v0.7.6
zed-editor>    Compiling value-bag-serde1 v1.11.1
zed-editor>    Compiling rand v0.9.2
zed-editor>    Compiling icu_locale_core v2.0.0
zed-editor>    Compiling icu_collections v2.0.0
zed-editor>    Compiling value-bag v1.11.1
zed-editor>    Compiling async-lock v3.4.1
zed-editor>    Compiling adler2 v2.0.1
zed-editor>    Compiling utf8_iter v1.0.4
zed-editor>    Compiling parking_lot v0.12.5
zed-editor>    Compiling rustc-hash v2.1.1
zed-editor>    Compiling syn v1.0.109
zed-editor>    Compiling miniz_oxide v0.8.9
zed-editor>    Compiling log v0.4.28
zed-editor>    Compiling rand_distr v0.5.1
zed-editor>    Compiling icu_provider v2.0.0
zed-editor>    Compiling futures-executor v0.3.31
zed-editor>    Compiling async-executor v1.13.3
zed-editor>    Compiling tracing v0.1.43
zed-editor>    Compiling mio v1.1.0
zed-editor>    Compiling icu_properties v2.0.1
zed-editor>    Compiling icu_normalizer v2.0.0
zed-editor>    Compiling half v2.7.1
zed-editor>    Compiling futures v0.3.31
zed-editor>    Compiling flate2 v1.1.4
zed-editor>    Compiling num-complex v0.4.6
zed-editor>    Compiling serde_derive_internals v0.29.1
zed-editor>    Compiling pin-project-internal v1.1.10
zed-editor>    Compiling memoffset v0.9.1
zed-editor>    Compiling winnow v0.7.13
zed-editor>    Compiling base64 v0.22.1
zed-editor>    Compiling rustix v0.38.44
zed-editor>    Compiling sha1_smol v1.0.1
zed-editor>    Compiling idna_adapter v1.2.1
zed-editor>    Compiling uuid v1.18.1
zed-editor>    Compiling bstr v1.12.0
zed-editor>    Compiling idna v1.1.0
zed-editor>    Compiling same-file v1.0.6
zed-editor>    Compiling linux-raw-sys v0.4.15
zed-editor>    Compiling walkdir v2.5.0
zed-editor>    Compiling schemars_derive v1.0.4
zed-editor>    Compiling hashbrown v0.14.5
zed-editor>    Compiling url v2.5.7
zed-editor>    Compiling globset v0.4.17
zed-editor>    Compiling libloading v0.8.9
zed-editor>    Compiling rust-embed-utils v8.7.2
zed-editor>    Compiling async-fs v2.2.0
zed-editor>    Compiling nix v0.29.0
zed-editor>    Compiling nix v0.30.1
zed-editor>    Compiling foldhash v0.1.5
zed-editor>    Compiling serde_json_lenient v0.2.4
zed-editor>    Compiling hashbrown v0.15.5
zed-editor>    Compiling rust-embed-impl v8.7.2
zed-editor>    Compiling dyn-clone v1.0.20
zed-editor>    Compiling polling v3.11.0
zed-editor>    Compiling iana-time-zone v0.1.64
zed-editor>    Compiling pin-project v1.1.10
zed-editor>    Compiling schemars v1.0.4
zed-editor>    Compiling waker-fn v1.2.0
zed-editor>    Compiling fastrand v1.9.0
zed-editor>    Compiling unicase v2.8.1
zed-editor>    Compiling tempfile v3.23.0
zed-editor>    Compiling async-signal v0.2.13
zed-editor>    Compiling async-net v2.0.0
zed-editor>    Compiling futures-lite v1.13.0
zed-editor>    Compiling toml_parser v1.0.4
zed-editor>    Compiling async-process v2.5.0
zed-editor>    Compiling collections v0.1.0 (/build/source/crates/collections)
zed-editor>    Compiling smol v2.0.2
zed-editor>    Compiling async-trait v0.1.89
zed-editor>    Compiling compression-core v0.4.29
zed-editor>    Compiling deflate64 v0.1.10
zed-editor>    Compiling toml_datetime v0.7.3
zed-editor>    Compiling chrono v0.4.42
zed-editor>    Compiling tokio-macros v2.6.0
zed-editor>    Compiling toml_edit v0.23.7
zed-editor>    Compiling compression-codecs v0.4.31
zed-editor>    Compiling num-bigint v0.4.6
zed-editor>    Compiling dirs-sys v0.3.7
zed-editor>    Compiling socket2 v0.6.1
zed-editor>    Compiling home v0.5.11
zed-editor>    Compiling async-compression v0.4.32
zed-editor>    Compiling dirs v4.0.0
zed-editor>    Compiling proc-macro-crate v3.4.0
zed-editor>    Compiling rust-embed v8.7.2
zed-editor>    Compiling tokio v1.48.0
zed-editor>    Compiling rustversion v1.0.22
zed-editor>    Compiling async_zip v0.0.18
zed-editor>    Compiling which v6.0.3
zed-editor>    Compiling command-fds v0.3.2
zed-editor>    Compiling itertools v0.14.0
zed-editor>    Compiling dunce v1.0.5
zed-editor>    Compiling take-until v0.2.0
zed-editor>    Compiling serde_urlencoded v0.7.1
zed-editor>    Compiling rustc_version v0.4.1
zed-editor>    Compiling siphasher v1.0.1
zed-editor>    Compiling hex v0.4.3
zed-editor>    Compiling num-rational v0.4.2
zed-editor>    Compiling time-core v0.1.6
zed-editor>    Compiling num-conv v0.1.0
zed-editor>    Compiling event-listener v2.5.3
zed-editor>    Compiling strum_macros v0.27.2
zed-editor>    Compiling memmap2 v0.9.8
zed-editor>    Compiling async-channel v1.9.0
zed-editor>    Compiling async-attributes v1.1.2
zed-editor>    Compiling async-global-executor v2.4.1
zed-editor>    Compiling dlib v0.5.2
zed-editor>    Compiling kv-log-macro v1.0.7
zed-editor>    Compiling rand_chacha v0.3.1
zed-editor>    Compiling enumflags2_derive v0.7.12
zed-editor>    Compiling num-iter v0.1.45
zed-editor>    Compiling hmac v0.12.1
zed-editor>    Compiling util v0.1.0 (/build/source/crates/util)
zed-editor>    Compiling async-std v1.13.2
zed-editor>    Compiling wayland-sys v0.31.7
zed-editor>    Compiling rand v0.8.5
zed-editor>    Compiling itertools v0.12.1
zed-editor>    Compiling unicode-width v0.2.2
zed-editor>    Compiling byteorder v1.5.0
zed-editor>    Compiling new_debug_unreachable v1.0.6
zed-editor>    Compiling zvariant_utils v3.2.1
zed-editor>    Compiling wayland-backend v0.3.11
zed-editor>    Compiling downcast-rs v1.2.1
zed-editor>    Compiling filetime v0.2.26
zed-editor>    Compiling xattr v0.2.3
zed-editor>    Compiling quick-xml v0.37.5
zed-editor>    Compiling zvariant_derive v5.8.0
zed-editor>    Compiling minimal-lexical v0.2.1
zed-editor>    Compiling scoped-tls v1.0.1
zed-editor>    Compiling wayland-client v0.31.11
zed-editor>    Compiling tinyvec_macros v0.1.1
zed-editor>    Compiling convert_case v0.4.0
zed-editor>    Compiling tinyvec v1.10.0
zed-editor>    Compiling strum v0.27.2
zed-editor>    Compiling nom v7.1.3
zed-editor>    Compiling derive_more v0.99.20
zed-editor>    Compiling wayland-scanner v0.31.7
zed-editor>    Compiling async-tar v0.5.1
zed-editor>    Compiling num v0.4.3
zed-editor>    Compiling strum_macros v0.26.4
zed-editor>    Compiling slotmap v1.0.7
zed-editor>    Compiling enumflags2 v0.7.12
zed-editor>    Compiling equator-macro v0.4.2
zed-editor>    Compiling crossbeam-queue v0.3.12
zed-editor>    Compiling thread_local v1.1.9
zed-editor>    Compiling static_assertions v1.1.0
zed-editor>    Compiling nu-ansi-term v0.50.3
zed-editor>    Compiling bit-vec v0.8.0
zed-editor>    Compiling option-ext v0.2.0
zed-editor>    Compiling unicode-segmentation v1.12.0
zed-editor>    Compiling endi v1.1.0
zed-editor>    Compiling equator v0.4.2
zed-editor>    Compiling bit-set v0.8.0
zed-editor>    Compiling zvariant v5.8.0
zed-editor>    Compiling tracing-log v0.2.0
zed-editor>    Compiling num-derive v0.4.2
zed-editor>    Compiling sharded-slab v0.1.7
zed-editor>    Compiling euclid v0.22.11
zed-editor>    Compiling ash v0.38.0+1.3.281
zed-editor>    Compiling roxmltree v0.20.0
zed-editor>    Compiling ztracing v0.1.0 (/build/source/crates/ztracing)
zed-editor>    Compiling powerfmt v0.2.0
zed-editor>    Compiling http_client v0.1.0 (/build/source/crates/http_client)
zed-editor>    Compiling deranged v0.5.4
zed-editor>    Compiling tracing-subscriber v0.3.22
zed-editor>    Compiling fontconfig-parser v0.5.8
zed-editor>    Compiling aligned-vec v0.6.4
zed-editor>    Compiling time-macros v0.2.24
zed-editor>    Compiling zbus_names v4.2.0
zed-editor>    Compiling zlog v0.1.0 (/build/source/crates/zlog)
zed-editor>    Compiling fdeflate v0.3.7
zed-editor>    Compiling profiling-procmacros v1.0.17
zed-editor>    Compiling async-broadcast v0.7.2
zed-editor>    Compiling block-padding v0.3.3
zed-editor>    Compiling num_cpus v1.17.0
zed-editor>    Compiling core_maths v0.1.1
zed-editor>    Compiling built v0.7.7
zed-editor>    Compiling httparse v1.10.1
zed-editor>    Compiling unicode-script v0.5.7
zed-editor>    Compiling rustc-hash v1.1.0
zed-editor>    Compiling float-cmp v0.9.0
zed-editor>    Compiling num_threads v0.1.7
zed-editor>    Compiling ztracing_macro v0.1.0 (/build/source/crates/ztracing_macro)
zed-editor>    Compiling unicode-properties v0.1.3
zed-editor>    Compiling rav1e v0.7.1
zed-editor>    Compiling strict-num v0.1.1
zed-editor>    Compiling time v0.3.44
zed-editor>    Compiling profiling v1.0.17
zed-editor>    Compiling ttf-parser v0.25.1
zed-editor>    Compiling inout v0.1.4
zed-editor>    Compiling zbus_macros v5.12.0
zed-editor>    Compiling v_frame v0.3.9
zed-editor>    Compiling lyon_geom v1.0.17
zed-editor>    Compiling pathfinder_simd v0.5.5
zed-editor>    Compiling gpu-alloc-types v0.3.0
zed-editor>    Compiling font-types v0.10.0
zed-editor>    Compiling serde_repr v0.1.20
zed-editor>    Compiling naga v25.0.1
zed-editor>    Compiling psm v0.1.27
zed-editor>    Compiling freetype-sys v0.20.1
zed-editor>    Compiling x11 v2.21.0
zed-editor>    Compiling yeslogic-fontconfig-sys v6.0.0
zed-editor>    Compiling quick-xml v0.30.0
zed-editor>    Compiling ordered-stream v0.2.0
zed-editor>    Compiling xcursor v0.3.10
zed-editor>    Compiling quick-error v2.0.1
zed-editor>    Compiling num-bigint-dig v0.8.6
zed-editor>    Compiling as-raw-xcb-connection v1.0.1
zed-editor>    Compiling arrayref v0.3.9
zed-editor>    Compiling xcb v1.6.0
zed-editor>    Compiling tiny-skia-path v0.11.4
zed-editor>    Compiling lyon_path v1.0.16
zed-editor>    Compiling read-fonts v0.35.0
zed-editor>    Compiling av1-grain v0.2.4
zed-editor>    Compiling cipher v0.4.4
zed-editor>    Compiling sum_tree v0.1.0 (/build/source/crates/sum_tree)
zed-editor>    Compiling codespan-reporting v0.12.0
zed-editor>    Compiling strum v0.26.3
zed-editor>    Compiling zbus v5.12.0
zed-editor>    Compiling gethostname v1.1.0
zed-editor>    Compiling kurbo v0.11.3
zed-editor>    Compiling spirv v0.3.0+sdk-1.3.268.0
zed-editor>    Compiling maybe-rayon v0.1.1
zed-editor>    Compiling rgb v0.8.52
zed-editor>    Compiling fax_derive v0.2.0
zed-editor>    Compiling arg_enum_proc_macro v0.3.4
zed-editor>    Compiling stacker v0.1.22
zed-editor>    Compiling simd_helpers v0.1.0
zed-editor>    Compiling proc-macro-error-attr2 v2.0.0
zed-editor>    Compiling hexf-parse v0.2.1
zed-editor>    Compiling bitstream-io v2.6.0
zed-editor>    Compiling raw-window-handle v0.6.2
zed-editor>    Compiling unicode-bidi v0.3.18
zed-editor>    Compiling unicode-bidi-mirroring v0.4.0
zed-editor>    Compiling noop_proc_macro v0.3.0
zed-editor>    Compiling x11rb-protocol v0.13.2
zed-editor>    Compiling imgref v1.12.0
zed-editor>    Compiling unicode-ccc v0.4.0
zed-editor>    Compiling xim-parser v0.2.1 (https://github.com/zed-industries/xim-rs.git?rev=16f35a2c881b815a2b6cdfd6687988e84f8447d8#16f35a2c)
zed-editor>    Compiling zune-core v0.4.12
zed-editor>    Compiling weezl v0.1.10
zed-editor>    Compiling zune-jpeg v0.4.21
zed-editor>    Compiling rustybuzz v0.20.1
zed-editor>    Compiling loop9 v0.1.5
zed-editor>    Compiling proc-macro-error2 v2.0.1
zed-editor>    Compiling fax v0.2.6
zed-editor>    Compiling svgtypes v0.15.3
zed-editor>    Compiling fontdb v0.23.0
zed-editor>    Compiling gpu-alloc v0.6.0
zed-editor>    Compiling png v0.17.16
zed-editor>    Compiling wayland-protocols v0.32.9
zed-editor>    Compiling dirs-sys v0.4.1
zed-editor>    Compiling hidden-trait v0.1.2
zed-editor>    Compiling skrifa v0.37.0
zed-editor>    Compiling simplecss v0.2.2
zed-editor>    Compiling avif-serialize v0.8.6
zed-editor>    Compiling zune-inflate v0.2.54
zed-editor>    Compiling pxfm v0.1.25
zed-editor>    Compiling is-docker v0.2.0
zed-editor>    Compiling color_quant v1.1.0
zed-editor>    Compiling mint v0.5.9
zed-editor>    Compiling ttf-parser v0.20.0
zed-editor>    Compiling bit_field v0.10.3
zed-editor>    Compiling unicode-ccc v0.2.0
zed-editor>    Compiling imagesize v0.13.0
zed-editor>    Compiling ash-window v0.13.0
zed-editor>    Compiling gpu-alloc-ash v0.7.0
zed-editor>    Compiling lebe v0.5.3
zed-editor>    Compiling zed-font-kit v0.14.1-zed (https://github.com/zed-industries/font-kit?rev=110523127440aefb11ce0cf280ae7c5071337ec5#11052312)
zed-editor>    Compiling dtor-proc-macro v0.0.5
zed-editor>    Compiling unicode-bidi-mirroring v0.2.0
zed-editor>    Compiling yazi v0.2.1
zed-editor>    Compiling byteorder-lite v0.1.0
zed-editor>    Compiling xmlwriter v0.1.0
zed-editor>    Compiling pollster v0.2.5
zed-editor>    Compiling zeno v0.3.3
zed-editor>    Compiling float_next_after v1.0.0
zed-editor>    Compiling data-url v0.3.2
zed-editor>    Compiling pico-args v0.5.0
zed-editor>    Compiling sys-locale v0.3.2
zed-editor>    Compiling unicode-vo v0.1.0
zed-editor>    Compiling atomic v0.5.3
zed-editor>    Compiling ttf-parser v0.21.1
zed-editor>    Compiling usvg v0.45.1
zed-editor>    Compiling swash v0.2.6
zed-editor>    Compiling lyon_tessellation v1.0.16
zed-editor>    Compiling postage v0.5.0
zed-editor>    Compiling image-webp v0.2.4
zed-editor>    Compiling x11rb v0.13.2
zed-editor>    Compiling gpui v0.2.2 (/build/source/crates/gpui)
zed-editor>    Compiling rustybuzz v0.14.1
zed-editor>    Compiling dtor v0.0.6
zed-editor>    Compiling fontdb v0.16.2
zed-editor>    Compiling exr v1.73.0
zed-editor>    Compiling blade-graphics v0.7.0
zed-editor>    Compiling moxcms v0.7.7
zed-editor>    Compiling gif v0.13.3
zed-editor>    Compiling is-wsl v0.4.0
zed-editor>    Compiling ravif v0.11.20
zed-editor>    Compiling ashpd v0.12.0
zed-editor>    Compiling tiny-skia v0.11.4
zed-editor>    Compiling dirs v5.0.1
zed-editor>    Compiling pathfinder_geometry v0.5.1
zed-editor>    Compiling tiff v0.10.3
zed-editor>    Compiling stacksafe-macro v0.1.4
zed-editor>    Compiling aes v0.8.4
zed-editor>    Compiling cbc v0.1.2
zed-editor>    Compiling lyon_algorithms v1.0.16
zed-editor>    Compiling png v0.18.0
zed-editor>    Compiling perf v0.1.0 (/build/source/tooling/perf)
zed-editor>    Compiling wayland-protocols v0.31.2
zed-editor>    Compiling pbkdf2 v0.12.2
zed-editor>    Compiling hkdf v0.12.4
zed-editor>    Compiling calloop v0.14.3 (https://github.com/zed-industries/calloop#eb6b4fd1)
zed-editor>    Compiling xim-ctext v0.3.0 (https://github.com/zed-industries/xim-rs.git?rev=16f35a2c881b815a2b6cdfd6687988e84f8447d8#16f35a2c)
zed-editor>    Compiling filedescriptor v0.8.3
zed-editor>    Compiling sysinfo v0.31.4
zed-editor>    Compiling qoi v0.4.1
zed-editor>    Compiling derive_refineable v0.1.0 (/build/source/crates/refineable/derive_refineable)
zed-editor>    Compiling md-5 v0.10.6
zed-editor>    Compiling ring v0.17.14
zed-editor>    Compiling nanorand v0.7.0
zed-editor>    Compiling self_cell v1.2.0
zed-editor>    Compiling grid v0.18.0
zed-editor>    Compiling float-ord v0.3.2
zed-editor>    Compiling xkeysym v0.2.1
zed-editor>    Compiling pathdiff v0.2.3
zed-editor>    Compiling ctor-proc-macro v0.0.6
zed-editor>    Compiling svg_fmt v0.4.5
zed-editor>    Compiling rangemap v1.6.0
zed-editor>    Compiling unicode-linebreak v0.1.5
zed-editor>    Compiling smol_str v0.2.2
zed-editor>    Compiling ctor v0.4.3
zed-editor>    Compiling etagere v0.2.15
zed-editor>    Compiling open v5.3.2
zed-editor>    Compiling cosmic-text v0.14.2
zed-editor>    Compiling taffy v0.9.0
zed-editor>    Compiling xkbcommon v0.8.0
zed-editor>    Compiling refineable v0.1.0 (/build/source/crates/refineable)
zed-editor>    Compiling flume v0.11.1
zed-editor>    Compiling wayland-protocols-plasma v0.2.0
zed-editor>    Compiling zed-scap v0.0.8-zed (https://github.com/zed-industries/scap?rev=4afea48c3b002197176fb19cd0f9b180dd36eaac#4afea48c)
zed-editor>    Compiling oo7 v0.5.0
zed-editor>    Compiling image v0.25.8
zed-editor>    Compiling calloop-wayland-source v0.4.1
zed-editor>    Compiling zed-xim v0.4.0-zed (https://github.com/zed-industries/xim-rs.git?rev=16f35a2c881b815a2b6cdfd6687988e84f8447d8#16f35a2c)
zed-editor>    Compiling util_macros v0.1.0 (/build/source/crates/util_macros)
zed-editor>    Compiling lyon v1.0.16
zed-editor>    Compiling stacksafe v0.1.4
zed-editor>    Compiling resvg v0.45.1
zed-editor>    Compiling blade-util v0.3.0
zed-editor>    Compiling x11-clipboard v0.9.3
zed-editor>    Compiling wayland-protocols-wlr v0.3.9
zed-editor>    Compiling ashpd v0.11.0
zed-editor>    Compiling wayland-cursor v0.31.11
zed-editor>    Compiling gpui_macros v0.1.0 (/build/source/crates/gpui_macros)
zed-editor>    Compiling blade-macros v0.3.0
zed-editor>    Compiling spin v0.10.0
zed-editor>    Compiling seahash v4.1.0
zed-editor>    Compiling circular-buffer v1.2.0
zed-editor>    Compiling inventory v0.3.21
zed-editor>    Compiling untrusted v0.9.0
zed-editor>    Compiling tree-sitter-language v0.1.5
zed-editor>    Compiling cmake v0.1.56
zed-editor>    Compiling fixedbitset v0.4.2
zed-editor>    Compiling fs_extra v1.3.0
zed-editor>    Compiling petgraph v0.6.5
zed-editor>    Compiling vcpkg v0.2.15
zed-editor>    Compiling unicode-xid v0.2.6
zed-editor>    Compiling aws-lc-rs v1.14.1
zed-editor>    Compiling aws-lc-sys v0.32.3
zed-editor>    Compiling itertools v0.10.5
zed-editor>    Compiling rustls-pki-types v1.12.0
zed-editor>    Compiling cranelift-isle v0.116.1
zed-editor>    Compiling cranelift-bitset v0.116.1
zed-editor>    Compiling cranelift-codegen-shared v0.116.1
zed-editor>    Compiling target-lexicon v0.13.3
zed-editor>    Compiling untrusted v0.7.1
zed-editor>    Compiling cranelift-entity v0.116.1
zed-editor>    Compiling prost-derive v0.9.0
zed-editor>    Compiling cranelift-codegen-meta v0.116.1
zed-editor>    Compiling tokio-util v0.7.16
zed-editor>    Compiling cobs v0.3.0
zed-editor>    Compiling wasmtime-versioned-export-macros v29.0.1
zed-editor>    Compiling postcard v1.1.3
zed-editor>    Compiling which v4.4.2
zed-editor>    Compiling gimli v0.31.1
zed-editor>    Compiling bumpalo v3.19.0
zed-editor>    Compiling rustls v0.23.33
zed-editor>    Compiling arbitrary v1.4.2
zed-editor>    Compiling wasmparser v0.221.3
zed-editor>    Compiling regalloc2 v0.11.2
zed-editor>    Compiling prost v0.9.0
zed-editor>    Compiling prost-build v0.9.0
zed-editor>    Compiling cranelift-control v0.116.1
zed-editor>    Compiling cranelift-bforest v0.116.1
zed-editor>    Compiling object v0.36.7
zed-editor>    Compiling cpp_demangle v0.4.5
zed-editor>    Compiling prost-types v0.9.0
zed-editor>    Compiling cranelift-codegen v0.116.1
zed-editor>    Compiling heck v0.3.3
zed-editor>    Compiling leb128 v0.2.5
zed-editor>    Compiling id-arena v2.2.1
zed-editor>    Compiling multimap v0.8.3
zed-editor>    Compiling wasm-encoder v0.221.3
zed-editor>    Compiling wasmtime-fiber v29.0.1
zed-editor>    Compiling ignore v0.4.24
zed-editor>    Compiling wasmtime-component-util v29.0.1
zed-editor>    Compiling rustc-demangle v0.1.26
zed-editor>    Compiling wasmtime-component-macro v29.0.1
zed-editor>    Compiling wasmtime v29.0.1
zed-editor>    Compiling paths v0.1.0 (/build/source/crates/paths)
zed-editor>    Compiling wasmtime-asm-macros v29.0.1
zed-editor>    Compiling strsim v0.11.1
zed-editor>    Compiling libz-sys v1.1.22
zed-editor>    Compiling memfd v0.6.5
zed-editor>    Compiling trait-variant v0.1.2
zed-editor>    Compiling wasmtime-jit-icache-coherence v29.0.1
zed-editor>    Compiling wasmtime-math v29.0.1
zed-editor>    Compiling wasmtime-slab v29.0.1
zed-editor>    Compiling sptr v0.3.2
zed-editor>    Compiling wasmtime-c-api-impl v29.0.1
zed-editor>    Compiling net v0.1.0 (/build/source/crates/net)
zed-editor>    Compiling proto v0.1.0 (/build/source/crates/proto)
zed-editor>    Compiling tree-sitter v0.25.10
zed-editor>    Compiling libgit2-sys v0.18.2+1.9.1
zed-editor>    Compiling urlencoding v2.1.3
zed-editor>    Compiling wit-parser v0.221.3
zed-editor>    Compiling rope v0.1.0 (/build/source/crates/rope)
zed-editor>    Compiling wasmprinter v0.221.3
zed-editor>    Compiling wasmtime-wit-bindgen v29.0.1
zed-editor>    Compiling wasmtime-environ v29.0.1
zed-editor>    Compiling tree-sitter-json v0.24.8
zed-editor>    Compiling wasmtime-c-api-macros v29.0.1
zed-editor>    Compiling ipnet v2.11.0
zed-editor>    Compiling clock v0.1.0 (/build/source/crates/clock)
zed-editor>    Compiling http-body-util v0.1.3
zed-editor>    Compiling zstd-sys v2.0.16+zstd.1.5.7
zed-editor>    Compiling inotify-sys v0.1.5
zed-editor>    Compiling streaming-iterator v0.1.9
zed-editor>    Compiling inotify v0.11.0
zed-editor>    Compiling text v0.1.0 (/build/source/crates/text)
zed-editor>    Compiling release_channel v0.1.0 (/build/source/crates/release_channel)
zed-editor>    Compiling askpass v0.1.0 (/build/source/crates/askpass)
zed-editor>    Compiling serde_path_to_error v0.1.20
zed-editor>    Compiling notify-types v2.0.0 (https://github.com/zed-industries/notify.git?rev=b4588b2e5aee68f4c0e100f140e808cbce7b1419#b4588b2e)
zed-editor>    Compiling convert_case v0.8.0
zed-editor>    Compiling notify v8.2.0 (https://github.com/zed-industries/notify.git?rev=b4588b2e5aee68f4c0e100f140e808cbce7b1419#b4588b2e)
zed-editor>    Compiling tower-service v0.3.3
zed-editor>    Compiling is_executable v1.0.5
zed-editor>    Compiling try-lock v0.2.5
zed-editor>    Compiling settings_macros v0.1.0 (/build/source/crates/settings_macros)
zed-editor>    Compiling want v0.3.1
zed-editor>    Compiling ec4rs v1.2.0
zed-editor>    Compiling zstd-safe v5.0.2+zstd.1.5.2
zed-editor>    Compiling utf-8 v0.7.6
zed-editor>    Compiling openssl-probe v0.1.6
zed-editor>    Compiling h2 v0.4.12
zed-editor>    Compiling sha1 v0.10.6
zed-editor>    Compiling data-encoding v2.9.0
zed-editor>    Compiling cranelift-native v0.116.1
zed-editor>    Compiling cranelift-frontend v0.116.1
zed-editor>    Compiling rustls-native-certs v0.8.2
zed-editor>    Compiling wasmtime-cranelift v29.0.1
zed-editor>    Compiling palette v0.7.6
zed-editor>    Compiling by_address v1.2.1
zed-editor>    Compiling palette_derive v0.7.6
zed-editor> error: rustc interrupted by SIGILL, printing backtrace
zed-editor>
zed-editor> /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0x9fc6ca) [0x7ffff33fc6ca]
zed-editor> /nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/libc.so.6(+0x419c0) [0x7ffff26419c0]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm13MemCpyOptPass20tryMergingIntoMemsetEPNS_11InstructionEPNS_5ValueES4_+0xcaf) [0x7fffeab529cf]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm13MemCpyOptPass12processStoreEPNS_9StoreInstERNS_21ilist_iterator_w_bitsINS_12ilist_detail12node_optionsINS_11InstructionELb0ELb0EvLb1ENS_10BasicBlockEEELb0ELb0EEE+0x130) [0x7fffeab5cfc0]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm13MemCpyOptPass17iterateOnFunctionERNS_8FunctionE+0xba) [0x7fffeab5d6da]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm13MemCpyOptPass7runImplERNS_8FunctionEPNS_17TargetLibraryInfoEPNS_9AAResultsEPNS_15AssumptionCacheEPNS_13DominatorTreeEPNS_17PostDominatorTreeEPNS_9MemorySSAE+0x17e) [0x7fffeab5df3e]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm13MemCpyOptPass3runERNS_8FunctionERNS_15AnalysisManagerIS1_JEEE+0x100) [0x7fffeab5e240]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(+0x5f5e0b2) [0x7fffee35e0b2]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm11PassManagerINS_8FunctionENS_15AnalysisManagerIS1_JEEEJEE3runERS1_RS3_+0x161) [0x7fffe93970c1]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(+0x43eab52) [0x7fffec7eab52]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm26CGSCCToFunctionPassAdaptor3runERNS_13LazyCallGraph3SCCERNS_15AnalysisManagerIS2_JRS1_EEES5_RNS_17CGSCCUpdateResultE+0x2e9) [0x7fffeb2f1609]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(+0x43e80a2) [0x7fffec7e80a2]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm11PassManagerINS_13LazyCallGraph3SCCENS_15AnalysisManagerIS2_JRS1_EEEJS4_RNS_17CGSCCUpdateResultEEE3runERS2_RS5_S4_S7_+0x198) [0x7fffeb2ec3a8]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(+0x29eb412) [0x7fffeadeb412]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm21DevirtSCCRepeatedPass3runERNS_13LazyCallGraph3SCCERNS_15AnalysisManagerIS2_JRS1_EEES5_RNS_17CGSCCUpdateResultE+0x256) [0x7fffeb2f2596]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(+0x29eb3c2) [0x7fffeadeb3c2]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm33ModuleToPostOrderCGSCCPassAdaptor3runERNS_6ModuleERNS_15AnalysisManagerIS1_JEEE+0xe2b) [0x7fffeb2eedab]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(+0x29eb4b2) [0x7fffeadeb4b2]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm11PassManagerINS_6ModuleENS_15AnalysisManagerIS1_JEEEJEE3runERS1_RS3_+0x4f8) [0x7fffe9398eb8]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm24ModuleInlinerWrapperPass3runERNS_6ModuleERNS_15AnalysisManagerIS1_JEEE+0x22c) [0x7fffeadeefec]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(+0x5f5b982) [0x7fffee35b982]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm11PassManagerINS_6ModuleENS_15AnalysisManagerIS1_JEEEJEE3runERS1_RS3_+0x4f8) [0x7fffe9398eb8]
zed-editor> /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0xebdd2e) [0x7ffff38bdd2e]
zed-editor> /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0xe33994) [0x7ffff3833994]
zed-editor> /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0xe38d92) [0x7ffff3838d92]
zed-editor> /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0xd9b762) [0x7ffff379b762]
zed-editor> /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(_RINvNtNtCsgkkM8Dex70h_3std3sys9backtrace28___rust_begin_short_backtraceNCINvXs0_CsgnK1NRlUIqU_18rustc_codegen_llvmNtB1g_18LlvmCodegenBackendNtNtNtCs6rYTWMs5OCf_17rustc_codegen_ssa6traits7backend19ExtraBackendMethods18spawn_named_threadNCINvNtNtB2k_4back5write10spawn_workB1O_E0uE0uEB1g_+0x118) [0x7ffff370db48]
zed-editor> /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0xd9fe08) [0x7ffff379fe08]
zed-editor> /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0x4221367) [0x7ffff6c21367]
zed-editor> /nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/libc.so.6(+0x9a97a) [0x7ffff269a97a]
zed-editor> /nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/libc.so.6(+0x122d2c) [0x7ffff2722d2c]
zed-editor>
zed-editor> note: we would appreciate a report at https://github.com/rust-lang/rust
zed-editor> note: backtrace dumped due to SIGILL! resuming signal
zed-editor>    Compiling base64ct v1.8.0
zed-editor>    Compiling hyper v1.7.0
zed-editor>    Compiling fast-srgb8 v1.0.0
zed-editor>    Compiling pem-rfc7468 v0.7.0
zed-editor>    Compiling der v0.7.10
zed-editor>    Compiling hyper-util v0.1.17
zed-editor>    Compiling spki v0.7.3
zed-editor>    Compiling pkcs8 v0.10.2
zed-editor>    Compiling pkcs1 v0.7.5
zed-editor>    Compiling zed_actions v0.1.0 (/build/source/crates/zed_actions)
zed-editor>    Compiling shellexpand v2.1.2
zed-editor>    Compiling signature v2.2.0
zed-editor>    Compiling zstd v0.11.2+zstd.1.5.2
zed-editor>    Compiling rsa v0.9.9
zed-editor>    Compiling lsp-types v0.95.1 (https://github.com/zed-industries/lsp-types?rev=b71ab4eeb27d9758be8092020a46fe33fbca4e33#b71ab4ee)
zed-editor>    Compiling watch v0.1.0 (/build/source/crates/watch)
zed-editor>    Compiling language v0.1.0 (/build/source/crates/language)
zed-editor>    Compiling fuzzy v0.1.0 (/build/source/crates/fuzzy)
zed-editor>    Compiling diffy v0.4.2
zed-editor>    Compiling imara-diff v0.1.8
zed-editor>    Compiling tokio-socks v0.5.2
zed-editor>    Compiling ciborium-io v0.2.2
zed-editor>    Compiling cloud_llm_client v0.1.0 (/build/source/crates/cloud_llm_client)
zed-editor>    Compiling ciborium-ll v0.2.2
zed-editor>    Compiling http v0.2.12
zed-editor>    Compiling rustls v0.21.12
zed-editor>    Compiling ciborium v0.2.2
zed-editor>    Compiling gpui_tokio v0.1.0 (/build/source/crates/gpui_tokio)
zed-editor>    Compiling webpki-roots v0.26.8
zed-editor>    Compiling nom v8.0.0
zed-editor>    Compiling http-body v0.4.6
zed-editor>    Compiling cloud_api_types v0.1.0 (/build/source/crates/cloud_api_types)
zed-editor>    Compiling async-lock v2.8.0
zed-editor>    Compiling telemetry_events v0.1.0 (/build/source/crates/telemetry_events)
zed-editor>    Compiling chunked_transfer v1.5.0
zed-editor>    Compiling ascii v1.1.0
zed-editor>    Compiling telemetry v0.1.0 (/build/source/crates/telemetry)
zed-editor>    Compiling credentials_provider v0.1.0 (/build/source/crates/credentials_provider)
zed-editor>    Compiling feature_flags v0.1.0 (/build/source/crates/feature_flags)
zed-editor>    Compiling tiny_http v0.8.2
zed-editor>    Compiling reborrow v0.5.5
zed-editor>    Compiling settings_json v0.1.0 (/build/source/crates/settings_json)
zed-editor>    Compiling migrator v0.1.0 (/build/source/crates/migrator)
zed-editor>    Compiling task v0.1.0 (/build/source/crates/task)
zed-editor>    Compiling seq-macro v0.3.6
zed-editor>    Compiling base64 v0.21.7
zed-editor>    Compiling lsp v0.1.0 (/build/source/crates/lsp)
zed-editor>    Compiling phf_shared v0.12.1
zed-editor>    Compiling phf_generator v0.12.1
zed-editor>    Compiling serde_spanned v0.6.9
zed-editor>    Compiling toml_datetime v0.6.11
zed-editor>    Compiling sync_wrapper v1.0.2
zed-editor>    Compiling toml_write v0.1.2
zed-editor>    Compiling tower-layer v0.3.3
zed-editor>    Compiling tower v0.5.2
zed-editor>    Compiling toml_edit v0.22.27
zed-editor>    Compiling phf_macros v0.12.1
zed-editor>    Compiling node_runtime v0.1.0 (/build/source/crates/node_runtime)
zed-editor>    Compiling icons v0.1.0 (/build/source/crates/icons)
zed-editor>    Compiling optfield v0.4.0
zed-editor>    Compiling phf v0.12.1
zed-editor>    Compiling dap-types v0.0.1 (https://github.com/zed-industries/dap-types?rev=1b461b310481d01e02b2603c16d7144b926339f8#1b461b31)
zed-editor>    Compiling documented-macros v0.9.2
zed-editor>    Compiling toml v0.8.23
zed-editor>    Compiling prost-derive v0.12.6
zed-editor>    Compiling documented v0.9.2
zed-editor>    Compiling menu v0.1.0 (/build/source/crates/menu)
zed-editor>    Compiling sct v0.7.1
zed-editor>    Compiling rustls-webpki v0.101.7
zed-editor>    Compiling ui_macros v0.1.0 (/build/source/crates/ui_macros)
zed-editor>    Compiling pulp v0.21.5
zed-editor>    Compiling signal-hook v0.3.18
zed-editor>    Compiling rustls-pemfile v1.0.4
zed-editor>    Compiling h2 v0.3.27
zed-editor>    Compiling symphonia-core v0.5.5
zed-editor>    Compiling socket2 v0.5.10
zed-editor>    Compiling httpdate v1.0.3
zed-editor>    Compiling cursor-icon v1.2.0
zed-editor>    Compiling dyn-stack-macros v0.1.3
zed-editor>    Compiling dyn-stack v0.13.2
zed-editor>    Compiling vte v0.15.0
zed-editor>    Compiling tokio-rustls v0.24.1
zed-editor>    Compiling rustls-native-certs v0.6.3
zed-editor>    Compiling rustix-openpty v0.2.0
zed-editor>    Compiling raw-cpuid v11.6.0
zed-editor>    Compiling hyper v0.14.32
zed-editor>    Compiling sysinfo v0.37.2
zed-editor>    Compiling yansi v1.0.1
zed-editor>    Compiling pulldown-cmark v0.12.2
zed-editor>    Compiling diff v0.1.13
zed-editor>    Compiling gemm-common v0.18.2
zed-editor>    Compiling pretty_assertions v1.4.1
zed-editor>    Compiling alacritty_terminal v0.25.1-rc1
zed-editor>    Compiling dyn-stack v0.10.0
zed-editor>    Compiling pulp v0.18.22
zed-editor>    Compiling const_format_proc_macros v0.2.34
zed-editor>    Compiling fancy-regex v0.16.2
zed-editor>    Compiling hyper-rustls v0.24.2
zed-editor>    Compiling raw-cpuid v10.7.0
zed-editor>    Compiling const_format v0.2.35
zed-editor>    Compiling gemm-common v0.17.1
zed-editor>    Compiling symphonia-metadata v0.5.5
zed-editor>    Compiling prost v0.12.6
zed-editor>    Compiling pori v0.0.0
zed-editor>    Compiling snippet v0.1.0 (/build/source/crates/snippet)
zed-editor>    Compiling bzip2-sys v0.1.13+1.0.8
zed-editor>    Compiling itertools v0.11.0
zed-editor>    Compiling linkify v0.10.0
zed-editor>    Compiling prettyplease v0.2.37
zed-editor>    Compiling prost-types v0.12.6
zed-editor>    Compiling crossbeam-channel v0.5.15
zed-editor>    Compiling wax v0.6.0
zed-editor>    Compiling scratch v1.0.9
zed-editor>    Compiling password-hash v0.4.2
zed-editor>    Compiling link-cplusplus v1.0.12
zed-editor>    Compiling multimap v0.10.1
zed-editor>    Compiling mime v0.3.17
zed-editor>    Compiling heck v0.4.1
zed-editor>    Compiling pbjson-build v0.6.2
zed-editor>    Compiling prost-build v0.12.6
zed-editor>    Compiling pbkdf2 v0.11.0
zed-editor>    Compiling bzip2 v0.4.4
zed-editor>    Compiling symphonia-utils-xiph v0.5.5
zed-editor>    Compiling gemm-f32 v0.18.2
zed-editor>    Compiling constant_time_eq v0.1.5
zed-editor>    Compiling cxxbridge-flags v1.0.187
zed-editor>    Compiling sync_wrapper v0.1.2
zed-editor>    Compiling cxx v1.0.187
zed-editor>    Compiling zip v0.6.6
zed-editor>    Compiling gemm-f16 v0.18.2
zed-editor>    Compiling pbjson-types v0.6.0
zed-editor>    Compiling gemm-f32 v0.17.1
zed-editor>    Compiling reqwest v0.11.27
zed-editor>    Compiling gemm-c32 v0.18.2
zed-editor>    Compiling gemm-c64 v0.18.2
zed-editor>    Compiling gemm-f64 v0.18.2
zed-editor>    Compiling mime_guess v2.0.5
zed-editor>    Compiling libsqlite3-sys v0.30.1
zed-editor>    Compiling codespan-reporting v0.13.0
zed-editor>    Compiling num_enum_derive v0.7.4
zed-editor>    Compiling yoke-derive v0.7.5
zed-editor>    Compiling alsa-sys v0.3.1
zed-editor>    Compiling fs2 v0.4.3
zed-editor>    Compiling zip v1.1.4
zed-editor>    Compiling webrtc-sys-build v0.3.6 (https://github.com/zed-industries/livekit-rust-sdks?rev=5f04705ac3f356350ae31534ffbc476abc9ea83d#5f04705a)
zed-editor>    Compiling cxx-build v1.0.187
zed-editor>    Compiling gemm v0.18.2
zed-editor>    Compiling num_enum v0.7.4
zed-editor>    Compiling yoke v0.7.5
zed-editor>    Compiling gemm-f16 v0.17.1
zed-editor>    Compiling gemm-c64 v0.17.1
zed-editor>    Compiling gemm-c32 v0.17.1
zed-editor>    Compiling gemm-f64 v0.17.1
zed-editor>    Compiling pbjson v0.6.0
zed-editor>    Compiling tokio-stream v0.1.17
zed-editor>    Compiling safetensors v0.4.5
zed-editor>    Compiling glob v0.3.3
zed-editor>    Compiling ug v0.4.0
zed-editor>    Compiling livekit-runtime v0.4.0 (https://github.com/zed-industries/livekit-rust-sdks?rev=5f04705ac3f356350ae31534ffbc476abc9ea83d#5f04705a)
zed-editor>    Compiling gemm v0.17.1
zed-editor>    Compiling rustls-pemfile v2.2.0
zed-editor>    Compiling float8 v0.4.2
zed-editor>    Compiling cxxbridge-macro v1.0.187
zed-editor>    Compiling strength_reduce v0.2.4
zed-editor>    Compiling cpal v0.16.0
zed-editor>    Compiling webrtc-sys v0.3.7 (https://github.com/zed-industries/livekit-rust-sdks?rev=5f04705ac3f356350ae31534ffbc476abc9ea83d#5f04705a)
zed-editor>    Compiling extended v0.1.0
zed-editor>    Compiling transpose v0.2.3
zed-editor>    Compiling symphonia-format-riff v0.5.5
zed-editor>    Compiling alsa v0.9.1
zed-editor>    Compiling candle-core v0.9.1 (https://github.com/zed-industries/candle?branch=9.1-patched#724d75eb)
zed-editor>    Compiling livekit-protocol v0.3.9 (https://github.com/zed-industries/livekit-rust-sdks?rev=5f04705ac3f356350ae31534ffbc476abc9ea83d#5f04705a)
zed-editor>    Compiling symphonia-format-ogg v0.5.5
zed-editor>    Compiling symphonia-codec-vorbis v0.5.5
zed-editor>    Compiling symphonia-bundle-flac v0.5.5
zed-editor>    Compiling symphonia-format-isomp4 v0.5.5
zed-editor>    Compiling symphonia-bundle-mp3 v0.5.5
zed-editor>    Compiling symphonia-codec-aac v0.5.5
zed-editor>    Compiling symphonia-codec-pcm v0.5.5
zed-editor>    Compiling zed_env_vars v0.1.0 (/build/source/crates/zed_env_vars)
zed-editor>    Compiling primal-check v0.3.4
zed-editor>    Compiling candle-onnx v0.9.1 (https://github.com/zed-industries/candle?branch=9.1-patched#724d75eb)
zed-editor>    Compiling dasp_sample v0.11.0
zed-editor>    Compiling rustfft v6.4.1
zed-editor>    Compiling candle-nn v0.9.1 (https://github.com/zed-industries/candle?branch=9.1-patched#724d75eb)
zed-editor>    Compiling symphonia v0.5.5
zed-editor>    Compiling unicode_categories v0.1.1
zed-editor>    Compiling indoc v2.0.6
zed-editor>    Compiling rtrb v0.3.2
zed-editor>    Compiling hound v3.5.1
zed-editor>    Compiling sqlformat v0.2.6
zed-editor>    Compiling rodio v0.21.1 (https://github.com/RustAudio/rodio?rev=e2074c6c2acf07b57cf717e076bdda7a9ac6e70b#e2074c6c)
zed-editor>    Compiling realfft v3.5.0
zed-editor>    Compiling rustls-webpki v0.103.7
zed-editor>    Compiling livekit_api v0.1.0 (/build/source/crates/livekit_api)
zed-editor>    Compiling git2 v0.20.2
zed-editor>    Compiling simple_asn1 v0.6.3
zed-editor>    Compiling pem v3.0.6
zed-editor>    Compiling sqlez v0.1.0 (/build/source/crates/sqlez)
zed-editor>    Compiling jsonwebtoken v9.3.1
zed-editor>    Compiling denoise v0.1.0 (/build/source/crates/denoise)
zed-editor>    Compiling crossbeam v0.8.4
zed-editor>    Compiling sqlez_macros v0.1.0 (/build/source/crates/sqlez_macros)
zed-editor> error: rustc interrupted by SIGSEGV, printing backtrace
zed-editor>
zed-editor> /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0x9fc6ca) [0x7ffff33fc6ca]
zed-editor> /nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/libc.so.6(+0x419c0) [0x7ffff26419c0]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZNK4llvm16AttributeSetNode17findEnumAttributeENS_9Attribute8AttrKindE+0x11) [0x7fffe91734b1]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZNK4llvm13AttributeList19getAttributeAtIndexEjNS_9Attribute8AttrKindE+0x2c) [0x7fffe917549c]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZNK4llvm8CallBase25getFnAttrOnCalledFunctionINS_9Attribute8AttrKindEEES2_T_+0x36) [0x7fffe9305646]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm16isRemovableAllocEPKNS_8CallBaseEPKNS_17TargetLibraryInfoE+0x1b5) [0x7fffeb4db255]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(+0x246922d) [0x7fffea86922d]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(+0x23fe363) [0x7fffea7fe363]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(+0x24005c1) [0x7fffea8005c1]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm15InstCombinePass3runERNS_8FunctionERNS_15AnalysisManagerIS1_JEEE+0x359) [0x7fffea801299]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(+0x5f5ccb2) [0x7fffee35ccb2]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm11PassManagerINS_8FunctionENS_15AnalysisManagerIS1_JEEEJEE3runERS1_RS3_+0x161) [0x7fffe93970c1]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(+0x43eab52) [0x7fffec7eab52]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm26CGSCCToFunctionPassAdaptor3runERNS_13LazyCallGraph3SCCERNS_15AnalysisManagerIS2_JRS1_EEES5_RNS_17CGSCCUpdateResultE+0x2e9) [0x7fffeb2f1609]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(+0x43e80a2) [0x7fffec7e80a2]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm11PassManagerINS_13LazyCallGraph3SCCENS_15AnalysisManagerIS2_JRS1_EEEJS4_RNS_17CGSCCUpdateResultEEE3runERS2_RS5_S4_S7_+0x198) [0x7fffeb2ec3a8]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(+0x29eb412) [0x7fffeadeb412]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm21DevirtSCCRepeatedPass3runERNS_13LazyCallGraph3SCCERNS_15AnalysisManagerIS2_JRS1_EEES5_RNS_17CGSCCUpdateResultE+0x256) [0x7fffeb2f2596]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(+0x29eb3c2) [0x7fffeadeb3c2]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm33ModuleToPostOrderCGSCCPassAdaptor3runERNS_6ModuleERNS_15AnalysisManagerIS1_JEEE+0xe2b) [0x7fffeb2eedab]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(+0x29eb4b2) [0x7fffeadeb4b2]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm11PassManagerINS_6ModuleENS_15AnalysisManagerIS1_JEEEJEE3runERS1_RS3_+0x4f8) [0x7fffe9398eb8]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm24ModuleInlinerWrapperPass3runERNS_6ModuleERNS_15AnalysisManagerIS1_JEEE+0x22c) [0x7fffeadeefec]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(+0x5f5b982) [0x7fffee35b982]
zed-editor> /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm11PassManagerINS_6ModuleENS_15AnalysisManagerIS1_JEEEJEE3runERS1_RS3_+0x4f8) [0x7fffe9398eb8]
zed-editor> /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0xebdd2e) [0x7ffff38bdd2e]
zed-editor> /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0xe33994) [0x7ffff3833994]
zed-editor> /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0xe38d92) [0x7ffff3838d92]
zed-editor> /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0xd9b762) [0x7ffff379b762]
zed-editor> /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(_RINvNtNtCsgkkM8Dex70h_3std3sys9backtrace28___rust_begin_short_backtraceNCINvXs0_CsgnK1NRlUIqU_18rustc_codegen_llvmNtB1g_18LlvmCodegenBackendNtNtNtCs6rYTWMs5OCf_17rustc_codegen_ssa6traits7backend19ExtraBackendMethods18spawn_named_threadNCINvNtNtB2k_4back5write10spawn_workB1O_E0uE0uEB1g_+0x118) [0x7ffff370db48]
zed-editor> /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0xd9fe08) [0x7ffff379fe08]
zed-editor> /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0x4221367) [0x7ffff6c21367]
zed-editor> /nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/libc.so.6(+0x9a97a) [0x7ffff269a97a]
zed-editor> /nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/libc.so.6(+0x122d2c) [0x7ffff2722d2c]
zed-editor>
zed-editor> note: we would appreciate a report at https://github.com/rust-lang/rust
zed-editor> help: you can increase rustc's stack size by setting RUST_MIN_STACK=16777216
zed-editor> note: backtrace dumped due to SIGSEGV! resuming signal
zed-editor>
zed-editor> thread 'main' (7885) panicked at cargo-auditable/src/rustc_wrapper.rs:109:39:
zed-editor> called `Option::unwrap()` on a `None` value
zed-editor> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
zed-editor> error: could not compile `gpui` (lib)
zed-editor>
zed-editor> Caused by:
zed-editor>   process didn't exit successfully: `/nix/store/643wq3snx1gl5mghc8xc0jh6pxbaxsnk-cargo-auditable-0.6.5/bin/cargo-auditable rustc --crate-name gpui --edition=2024 crates/gpui/src/gpui.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 -C linker-plugin-lto -C codegen-units=1 -C debuginfo=1 '--allow=clippy::style' --allow=unexpected_cfgs '--allow=clippy::type_complexity' '--allow=clippy::too_many_arguments' '--deny=clippy::todo' '--allow=clippy::single_range_in_vec_init' '--deny=clippy::redundant_clone' '--allow=clippy::nonminimal_bool' '--allow=clippy::let_underscore_future' '--allow=clippy::large_enum_variant' '--deny=clippy::disallowed_methods' '--deny=clippy::declare_interior_mutable_const' '--deny=clippy::dbg_macro' --cfg 'feature="as-raw-xcb-connection"' --cfg 'feature="ashpd"' --cfg 'feature="bitflags"' --cfg 'feature="blade-graphics"' --cfg 'feature="blade-macros"' --cfg 'feature="blade-util"' --cfg 'feature="bytemuck"' --cfg 'feature="calloop-wayland-source"' --cfg 'feature="cosmic-text"' --cfg 'feature="filedescriptor"' --cfg 'feature="font-kit"' --cfg 'feature="open"' --cfg 'feature="scap"' --cfg 'feature="screen-capture"' --cfg 'feature="wayland"' --cfg 'feature="wayland-backend"' --cfg 'feature="wayland-client"' --cfg 'feature="wayland-cursor"' --cfg 'feature="wayland-protocols"' --cfg 'feature="wayland-protocols-plasma"' --cfg 'feature="wayland-protocols-wlr"' --cfg 'feature="windows-manifest"' --cfg 'feature="x11"' --cfg 'feature="x11-clipboard"' --cfg 'feature="x11rb"' --cfg 'feature="xim"' --cfg 'feature="xkbcommon"' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values("as-raw-xcb-connection", "ashpd", "backtrace", "bitflags", "blade-graphics", "blade-macros", "blade-util", "bytemuck", "calloop-wayland-source", "cosmic-text", "default", "filedescriptor", "font-kit", "inspector", "leak-detection", "macos-blade", "objc2", "objc2-metal", "open", "runtime_shaders", "scap", "screen-capture", "test-support", "wayland", "wayland-backend", "wayland-client", "wayland-cursor", "wayland-protocols", "wayland-protocols-plasma", "wayland-protocols-wlr", "windows-manifest", "x11", "x11-clipboard", "x11rb", "xim", "xkbcommon"))' -C metadata=7ec166bf7ec6b95c -C extra-filename=-5bb7ba1ab12ad045 --out-dir /build/source/target/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/nix/store/myvv172x2am72534zgn9wx0qp5amq6a8-gcc-wrapper-14.3.0/bin/cc -L dependency=/build/source/target/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern anyhow=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libanyhow-ca2fe78dd5e4dde6.rmeta --extern as_raw_xcb_connection=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libas_raw_xcb_connection-ee7599f0cfa5b108.rmeta --extern ashpd=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libashpd-a1d92e3987db6d71.rmeta --extern async_task=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libasync_task-c63d0a1e5b10b401.rmeta --extern bitflags=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libbitflags-7aba249a83206ef0.rmeta --extern blade_graphics=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libblade_graphics-ff06ae2849a2d088.rmeta --extern blade_macros=/build/source/target/release/deps/libblade_macros-b7d5966ee18a6887.so --extern blade_util=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libblade_util-deb18b256754727c.rmeta --extern bytemuck=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libbytemuck-d7a9987a27374f45.rmeta --extern calloop=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcalloop-e506fd0cd84595b3.rmeta --extern calloop_wayland_source=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcalloop_wayland_source-b1028ac107a4bad0.rmeta --extern circular_buffer=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcircular_buffer-ed2bde9da455a1a9.rmeta --extern collections=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcollections-b5d72275a7d461d7.rmeta --extern cosmic_text=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcosmic_text-4a78327979f6c7e7.rmeta --extern ctor=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libctor-acfabf75037b1bd0.rmeta --extern derive_more=/build/source/target/release/deps/libderive_more-8128509429fe9ded.so --extern etagere=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libetagere-6e5bcfe8e274f99e.rmeta --extern filedescriptor=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libfiledescriptor-ad5c39c65e629c22.rmeta --extern flume=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libflume-223917b33d341659.rmeta --extern futures=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libfutures-75c46c28144acb49.rmeta --extern gpui_macros=/build/source/target/release/deps/libgpui_macros-5861a7259dcf56b6.so --extern http_client=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libhttp_client-682c1c227ed841f3.rmeta --extern image=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libimage-5302d3a307d0c726.rmeta --extern inventory=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libinventory-689d2d159c9e2c0d.rmeta --extern itertools=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libitertools-a705446e03d6a7f3.rmeta --extern libc=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblibc-a0468cc6aa1148c2.rmeta --extern log=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblog-3184b8da6ed02a3c.rmeta --extern lyon=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblyon-c7ce4304fc5ebb1d.rmeta --extern num_cpus=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnum_cpus-23b4931fdaf4d09e.rmeta --extern oo7=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liboo7-b98849240ec45bba.rmeta --extern open=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libopen-42ff02eb2b033d31.rmeta --extern parking=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libparking-f110749aa9fb3772.rmeta --extern parking_lot=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libparking_lot-15856e581a9ce2d2.rmeta --extern pathfinder_geometry=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpathfinder_geometry-82672797b4d5bc33.rmeta --extern pin_project=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpin_project-de643862bd9b2a00.rmeta --extern postage=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpostage-c4964f1629dd39a7.rmeta --extern profiling=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libprofiling-152fccece8921c75.rmeta --extern rand=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librand-335423bf9d9c7b68.rmeta --extern raw_window_handle=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libraw_window_handle-35a8641d04a18025.rmeta --extern refineable=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librefineable-53e163487e3912fa.rmeta --extern resvg=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libresvg-6d3c8a73c13c3ac5.rmeta --extern schemars=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libschemars-411247cdfb044faf.rmeta --extern seahash=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libseahash-1c67b0e1999b77e7.rmeta --extern semver=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libsemver-2a6a4bb50037f700.rmeta --extern serde=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde-cfab8d8d18058435.rmeta --extern serde_json=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde_json-483377e272c2d319.rmeta --extern slotmap=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libslotmap-398ed825105164c7.rmeta --extern smallvec=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libsmallvec-a08e2badcd7e8317.rmeta --extern smol=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libsmol-806fad6555bfc0a4.rmeta --extern spin=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libspin-c901513e59aa31bd.rmeta --extern stacksafe=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libstacksafe-19f83e9fd4d9df46.rmeta --extern strum=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libstrum-e0ea451bdd12511e.rmeta --extern sum_tree=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libsum_tree-1e0f983bbbc0b7aa.rmeta --extern taffy=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtaffy-5a4c32e808fa4e04.rmeta --extern thiserror=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libthiserror-c5b865c0e1c9a584.rmeta --extern usvg=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libusvg-a26e5cf11e3d34dc.rmeta --extern util=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libutil-728ca0cbd687d872.rmeta --extern util_macros=/build/source/target/release/deps/libutil_macros-e8240c00ec60535e.so --extern uuid=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libuuid-51cedcf9b2ee3e75.rmeta --extern waker_fn=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwaker_fn-b1d51e4d2f0afba1.rmeta --extern wayland_backend=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_backend-2236502072e8538b.rmeta --extern wayland_client=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_client-83e2c4c2fbabfefb.rmeta --extern wayland_cursor=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_cursor-107d7377fa798c30.rmeta --extern wayland_protocols=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_protocols-84eb7c055d649680.rmeta --extern wayland_protocols_plasma=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_protocols_plasma-30c6edbcedd652f9.rmeta --extern wayland_protocols_wlr=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_protocols_wlr-defb107dd38d39b1.rmeta --extern x11_clipboard=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libx11_clipboard-3e32d8c0f473353b.rmeta --extern x11rb=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libx11rb-e4f0650c914c7d4c.rmeta --extern xkbcommon=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libxkbcommon-1ae82f5b8c754128.rmeta --extern font_kit=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libzed_font_kit-da1702b997fbcb62.rmeta --extern scap=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libzed_scap-6cbec76be6124085.rmeta --extern xim=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libzed_xim-c4c49dbf1b899508.rmeta -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/psm-e422f3bfc06db2de/out -L native=/nix/store/v01azmdcxc66chw5iqfdhdga9sc731xi-freetype-2.13.3/lib -L native=/nix/store/sqipwxa26zz6dadvawhy7xb66hs7zs8v-libx11-1.8.12/lib --check-cfg 'cfg(gles)'` (exit status: 101)
zed-editor> warning: build failed, waiting for other jobs to finish...
error: Cannot build '/nix/store/p5l94zz05ljdzmiigk4q3kh3h91xcfw4-zed-editor-0.218.6.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/gk5lmfpkmfayg5acgb238pnrqgjnrhi8-zed-editor-0.218.6
         /nix/store/psl1bhanfm0ngjsh313h9d7fdmyc4wvd-zed-editor-0.218.6-remote_server
       Last 25 log lines:
       > /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm24ModuleInlinerWrapperPass3runERNS_6ModuleERNS_15AnalysisManagerIS1_JEEE+0x22c) [0x7fffeadeefec]
       > /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(+0x5f5b982) [0x7fffee35b982]
       > /nix/store/ysmxd90m4p4d3b81v4k43w0al9wbixf3-llvm-21.1.7-lib/lib/libLLVM.so.21.1(_ZN4llvm11PassManagerINS_6ModuleENS_15AnalysisManagerIS1_JEEEJEE3runERS1_RS3_+0x4f8) [0x7fffe9398eb8]
       > /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0xebdd2e) [0x7ffff38bdd2e]
       > /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0xe33994) [0x7ffff3833994]
       > /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0xe38d92) [0x7ffff3838d92]
       > /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0xd9b762) [0x7ffff379b762]
       > /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(_RINvNtNtCsgkkM8Dex70h_3std3sys9backtrace28___rust_begin_short_backtraceNCINvXs0_CsgnK1NRlUIqU_18rustc_codegen_llvmNtB1g_18LlvmCodegenBackendNtNtNtCs6rYTWMs5OCf_17rustc_codegen_ssa6traits7backend19ExtraBackendMethods18spawn_named_threadNCINvNtNtB2k_4back5write10spawn_workB1O_E0uE0uEB1g_+0x118) [0x7ffff370db48]
       > /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0xd9fe08) [0x7ffff379fe08]
       > /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0x4221367) [0x7ffff6c21367]
       > /nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/libc.so.6(+0x9a97a) [0x7ffff269a97a]
       > /nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/libc.so.6(+0x122d2c) [0x7ffff2722d2c]
       >
       > note: we would appreciate a report at https://github.com/rust-lang/rust
       > help: you can increase rustc's stack size by setting RUST_MIN_STACK=16777216
       > note: backtrace dumped due to SIGSEGV! resuming signal
       >
       > thread 'main' (7885) panicked at cargo-auditable/src/rustc_wrapper.rs:109:39:
       > called `Option::unwrap()` on a `None` value
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > error: could not compile `gpui` (lib)
       >
       > Caused by:
       >   process didn't exit successfully: `/nix/store/643wq3snx1gl5mghc8xc0jh6pxbaxsnk-cargo-auditable-0.6.5/bin/cargo-auditable rustc --crate-name gpui --edition=2024 crates/gpui/src/gpui.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 -C linker-plugin-lto -C codegen-units=1 -C debuginfo=1 '--allow=clippy::style' --allow=unexpected_cfgs '--allow=clippy::type_complexity' '--allow=clippy::too_many_arguments' '--deny=clippy::todo' '--allow=clippy::single_range_in_vec_init' '--deny=clippy::redundant_clone' '--allow=clippy::nonminimal_bool' '--allow=clippy::let_underscore_future' '--allow=clippy::large_enum_variant' '--deny=clippy::disallowed_methods' '--deny=clippy::declare_interior_mutable_const' '--deny=clippy::dbg_macro' --cfg 'feature="as-raw-xcb-connection"' --cfg 'feature="ashpd"' --cfg 'feature="bitflags"' --cfg 'feature="blade-graphics"' --cfg 'feature="blade-macros"' --cfg 'feature="blade-util"' --cfg 'feature="bytemuck"' --cfg 'feature="calloop-wayland-source"' --cfg 'feature="cosmic-text"' --cfg 'feature="filedescriptor"' --cfg 'feature="font-kit"' --cfg 'feature="open"' --cfg 'feature="scap"' --cfg 'feature="screen-capture"' --cfg 'feature="wayland"' --cfg 'feature="wayland-backend"' --cfg 'feature="wayland-client"' --cfg 'feature="wayland-cursor"' --cfg 'feature="wayland-protocols"' --cfg 'feature="wayland-protocols-plasma"' --cfg 'feature="wayland-protocols-wlr"' --cfg 'feature="windows-manifest"' --cfg 'feature="x11"' --cfg 'feature="x11-clipboard"' --cfg 'feature="x11rb"' --cfg 'feature="xim"' --cfg 'feature="xkbcommon"' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values("as-raw-xcb-connection", "ashpd", "backtrace", "bitflags", "blade-graphics", "blade-macros", "blade-util", "bytemuck", "calloop-wayland-source", "cosmic-text", "default", "filedescriptor", "font-kit", "inspector", "leak-detection", "macos-blade", "objc2", "objc2-metal", "open", "runtime_shaders", "scap", "screen-capture", "test-support", "wayland", "wayland-backend", "wayland-client", "wayland-cursor", "wayland-protocols", "wayland-protocols-plasma", "wayland-protocols-wlr", "windows-manifest", "x11", "x11-clipboard", "x11rb", "xim", "xkbcommon"))' -C metadata=7ec166bf7ec6b95c -C extra-filename=-5bb7ba1ab12ad045 --out-dir /build/source/target/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/nix/store/myvv172x2am72534zgn9wx0qp5amq6a8-gcc-wrapper-14.3.0/bin/cc -L dependency=/build/source/target/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern anyhow=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libanyhow-ca2fe78dd5e4dde6.rmeta --extern as_raw_xcb_connection=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libas_raw_xcb_connection-ee7599f0cfa5b108.rmeta --extern ashpd=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libashpd-a1d92e3987db6d71.rmeta --extern async_task=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libasync_task-c63d0a1e5b10b401.rmeta --extern bitflags=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libbitflags-7aba249a83206ef0.rmeta --extern blade_graphics=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libblade_graphics-ff06ae2849a2d088.rmeta --extern blade_macros=/build/source/target/release/deps/libblade_macros-b7d5966ee18a6887.so --extern blade_util=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libblade_util-deb18b256754727c.rmeta --extern bytemuck=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libbytemuck-d7a9987a27374f45.rmeta --extern calloop=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcalloop-e506fd0cd84595b3.rmeta --extern calloop_wayland_source=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcalloop_wayland_source-b1028ac107a4bad0.rmeta --extern circular_buffer=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcircular_buffer-ed2bde9da455a1a9.rmeta --extern collections=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcollections-b5d72275a7d461d7.rmeta --extern cosmic_text=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcosmic_text-4a78327979f6c7e7.rmeta --extern ctor=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libctor-acfabf75037b1bd0.rmeta --extern derive_more=/build/source/target/release/deps/libderive_more-8128509429fe9ded.so --extern etagere=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libetagere-6e5bcfe8e274f99e.rmeta --extern filedescriptor=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libfiledescriptor-ad5c39c65e629c22.rmeta --extern flume=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libflume-223917b33d341659.rmeta --extern futures=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libfutures-75c46c28144acb49.rmeta --extern gpui_macros=/build/source/target/release/deps/libgpui_macros-5861a7259dcf56b6.so --extern http_client=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libhttp_client-682c1c227ed841f3.rmeta --extern image=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libimage-5302d3a307d0c726.rmeta --extern inventory=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libinventory-689d2d159c9e2c0d.rmeta --extern itertools=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libitertools-a705446e03d6a7f3.rmeta --extern libc=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblibc-a0468cc6aa1148c2.rmeta --extern log=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblog-3184b8da6ed02a3c.rmeta --extern lyon=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblyon-c7ce4304fc5ebb1d.rmeta --extern num_cpus=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnum_cpus-23b4931fdaf4d09e.rmeta --extern oo7=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liboo7-b98849240ec45bba.rmeta --extern open=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libopen-42ff02eb2b033d31.rmeta --extern parking=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libparking-f110749aa9fb3772.rmeta --extern parking_lot=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libparking_lot-15856e581a9ce2d2.rmeta --extern pathfinder_geometry=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpathfinder_geometry-82672797b4d5bc33.rmeta --extern pin_project=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpin_project-de643862bd9b2a00.rmeta --extern postage=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpostage-c4964f1629dd39a7.rmeta --extern profiling=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libprofiling-152fccece8921c75.rmeta --extern rand=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librand-335423bf9d9c7b68.rmeta --extern raw_window_handle=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libraw_window_handle-35a8641d04a18025.rmeta --extern refineable=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librefineable-53e163487e3912fa.rmeta --extern resvg=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libresvg-6d3c8a73c13c3ac5.rmeta --extern schemars=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libschemars-411247cdfb044faf.rmeta --extern seahash=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libseahash-1c67b0e1999b77e7.rmeta --extern semver=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libsemver-2a6a4bb50037f700.rmeta --extern serde=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde-cfab8d8d18058435.rmeta --extern serde_json=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde_json-483377e272c2d319.rmeta --extern slotmap=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libslotmap-398ed825105164c7.rmeta --extern smallvec=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libsmallvec-a08e2badcd7e8317.rmeta --extern smol=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libsmol-806fad6555bfc0a4.rmeta --extern spin=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libspin-c901513e59aa31bd.rmeta --extern stacksafe=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libstacksafe-19f83e9fd4d9df46.rmeta --extern strum=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libstrum-e0ea451bdd12511e.rmeta --extern sum_tree=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libsum_tree-1e0f983bbbc0b7aa.rmeta --extern taffy=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtaffy-5a4c32e808fa4e04.rmeta --extern thiserror=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libthiserror-c5b865c0e1c9a584.rmeta --extern usvg=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libusvg-a26e5cf11e3d34dc.rmeta --extern util=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libutil-728ca0cbd687d872.rmeta --extern util_macros=/build/source/target/release/deps/libutil_macros-e8240c00ec60535e.so --extern uuid=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libuuid-51cedcf9b2ee3e75.rmeta --extern waker_fn=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwaker_fn-b1d51e4d2f0afba1.rmeta --extern wayland_backend=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_backend-2236502072e8538b.rmeta --extern wayland_client=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_client-83e2c4c2fbabfefb.rmeta --extern wayland_cursor=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_cursor-107d7377fa798c30.rmeta --extern wayland_protocols=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_protocols-84eb7c055d649680.rmeta --extern wayland_protocols_plasma=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_protocols_plasma-30c6edbcedd652f9.rmeta --extern wayland_protocols_wlr=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libwayland_protocols_wlr-defb107dd38d39b1.rmeta --extern x11_clipboard=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libx11_clipboard-3e32d8c0f473353b.rmeta --extern x11rb=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libx11rb-e4f0650c914c7d4c.rmeta --extern xkbcommon=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libxkbcommon-1ae82f5b8c754128.rmeta --extern font_kit=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libzed_font_kit-da1702b997fbcb62.rmeta --extern scap=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libzed_scap-6cbec76be6124085.rmeta --extern xim=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libzed_xim-c4c49dbf1b899508.rmeta -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/psm-e422f3bfc06db2de/out -L native=/nix/store/v01azmdcxc66chw5iqfdhdga9sc731xi-freetype-2.13.3/lib -L native=/nix/store/sqipwxa26zz6dadvawhy7xb66hs7zs8v-libx11-1.8.12/lib --check-cfg 'cfg(gles)'` (exit status: 101)
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/p5l94zz05ljdzmiigk4q3kh3h91xcfw4-zed-editor-0.218.6.drv
error: Cannot build '/nix/store/4g8liz623ywbkwbql11yr0xa272rp465-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ahdij4m8j9486p41cx923dvl0sw6fnxl-man-paths
error: Cannot build '/nix/store/2x3643935dcn0p8wp2qsp0c9cynskrpw-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gdx2wnb3h2dqm2p14srx8s5rdrfjjzq1-system-path
error: Cannot build '/nix/store/38kkfyyjkfwkva5vq24iz03sh4njr4a2-zed-editor-0.218.6_fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/knvh4h5bjql6dqbymblap8nvk19hcd7y-zed-editor-0.218.6_fish-completions
error: Build failed due to failed dependency
error: Cannot build '/nix/store/nc9szb3wd99gxk6r1kzj295r4dfkhv55-X-Restart-Triggers-polkit.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/d35swmi4yy3sm0ij1b16hz67wqln9q17-X-Restart-Triggers-polkit
error: Cannot build '/nix/store/amylmh4d69pbpvwx5ab8cv8cil6r59s7-dbus-1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3qwqcc7rpf52jg0vfsx6fymk72wndygn-dbus-1
error: Cannot build '/nix/store/jrj1v06sm91b0bc70hw0h8r1bkk3hldf-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/v6j4i455ljivn865s5kmkwlg7mxgnlg8-etc
error: Cannot build '/nix/store/x0adsf5hyg7nb3jwpc72fwhs74fpaqpy-man-cache.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5lxzh58alviy0z4d73xy1vw5xjmlzxf8-man-cache
error: Cannot build '/nix/store/xi9h9yjfh2ny432rr1dkm73q6225kjig-nixos-system-nix-25.11.20260110.d030887.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/k4qjp8jahqldfq25ni8jfxsjki16g5p1-nixos-system-nix-25.11.20260110.d030887
error: Cannot build '/nix/store/v3bjjnrpb23xs2y97szybc6x6nyvnd6b-system_fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lm3642afmc4d6m0b80q5d059hyh1zmm5-system_fish-completions
error: Cannot build '/nix/store/4nx3282y3b9gcl14dsdfr6gmqg90qy7a-unit-accounts-daemon.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mb4z1x1g4ja0k26nz55f1srzqw7f2mxr-unit-accounts-daemon.service
┏━ 12 Errors:
 ⋮
┃        > /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0xd9b762) [0x7ffff379b762]
┃        > /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(_RINvNtNtCsgkkM8Dex70h_3std3sys9backtrace28___rust_begin_short_backtraceNCIN…
┃        > /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0xd9fe08) [0x7ffff379fe08]
┃        > /nix/store/4lrl88qcr3ma8h0ba31jjf34xfv3f6bk-rustc-1.91.1/bin/../lib/librustc_driver-a6da55e7a5df4869.so(+0x4221367) [0x7ffff6c21367]
┃        > /nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/libc.so.6(+0x9a97a) [0x7ffff269a97a]
┃        > /nix/store/wqfs0wh0wp6vdcbbck3wzk5v15qy17m7-glibc-2.40-66/lib/libc.so.6(+0x122d2c) [0x7ffff2722d2c]
┃        >
┃        > note: we would appreciate a report at https://github.com/rust-lang/rust
┃        > help: you can increase rustc's stack size by setting RUST_MIN_STACK=16777216
┃        > note: backtrace dumped due to SIGSEGV! resuming signal
┃        >
┃        > thread 'main' (7885) panicked at cargo-auditable/src/rustc_wrapper.rs:109:39:
┃        > called `Option::unwrap()` on a `None` value
┃        > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
┃        > error: could not compile `gpui` (lib)
┃        >
┃        > Caused by:
┃        >   process didn't exit successfully: `/nix/store/643wq3snx1gl5mghc8xc0jh6pxbaxsnk-cargo-auditable-0.6.5/bin/cargo-auditable rustc --crate-name gpui --edition=2024 crates/gpui/src/gp…
┃        > warning: build failed, waiting for other jobs to finish...
┃        For full logs, run:
┃          nix log /nix/store/p5l94zz05ljdzmiigk4q3kh3h91xcfw4-zed-editor-0.218.6.drv
┣━ Dependency Graph:
┃    ┌─ ⏸ system_fish-completions waiting for 1 ⏵
┃    │     ┌─ ⏸ man-paths waiting for 1 ⏵
┃    │  ┌─ ⏸ man-cache
┃    ├─ ⏸ etc-man_db.conf
┃    │        ┌─ ⏸ dbus-1 waiting for 1 ⏵
┃    │     ┌─ ⏸ X-Restart-Triggers-dbus
┃    │  ┌─ ⏸ unit-dbus.service
┃    │  │  ┌─ ⏸ X-Restart-Triggers-polkit waiting for 1 ⏵
┃    │  ├─ ⏸ unit-polkit.service
┃    │  ├─ ⏸ unit-accounts-daemon.service waiting for 1 ⏵
┃    ├─ ⏸ system-units
┃ ┌─ ⏸ etc
┃ │  ┌─ ⏵ zed-editor-0.218.6 (buildPhase) ⏱ 15m25s
┃ ├─ ⏸ system-path
┃ ⏸ nixos-system-nix-25.11.20260110.d030887
┣━━━ Builds
┗━ ∑ ⏵ 1 │ ✔ 0 │ ⏸ 17 │ ⚠ Exited with 12 errors reported by nix at 01:11:17 after 15m54s
Error:
   0: Failed to build configuration
   1: Command exited with status Exited(1)

Location:
   src/commands.rs:693
```
