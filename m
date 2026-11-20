From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wordcraft on aarch64-darwin
Date: Fri, 20 Nov 2026 20:10:33 +0000
Message-ID: <590982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590982
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

1. Build wordcraft on aarch64-darwin

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/353168247

### Relevant log output

```console
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/3n5flaq3zifnyy9c4n3wykvh6f3i5l3x-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/var/nix/builds/nix-65992-2502320623/source/Cargo.lock and /nix/var/nix/builds/nix-65992-2502320623/wordcraft-0.18.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 10 --target aarch64-apple-darwin --offline --profile release --package=wordcraft --package=wordcraft-cli
[1m[92m   Compiling[0m proc-macro2 v1.0.107
[1m[92m   Compiling[0m quote v1.0.47
[1m[92m   Compiling[0m unicode-ident v1.0.26
[1m[92m   Compiling[0m serde_core v1.0.229
[1m[92m   Compiling[0m serde v1.0.229
[1m[92m   Compiling[0m bitflags v2.13.2
[1m[92m   Compiling[0m cfg-if v1.0.5
[1m[92m   Compiling[0m libc v0.2.191
[1m[92m   Compiling[0m thiserror v2.0.21
[1m[92m   Compiling[0m log v0.4.34
[1m[92m   Compiling[0m libm v0.2.16
[1m[92m   Compiling[0m autocfg v1.5.1
[1m[92m   Compiling[0m simd-adler32 v0.3.10
[1m[92m   Compiling[0m foldhash v0.2.0
[1m[92m   Compiling[0m once_cell v1.21.4
[1m[92m   Compiling[0m adler2 v2.0.1
[1m[92m   Compiling[0m objc2-encode v4.1.0
[1m[92m   Compiling[0m crc32fast v1.5.2
[1m[92m   Compiling[0m num-traits v0.2.19
[1m[92m   Compiling[0m miniz_oxide v0.9.1
[1m[92m   Compiling[0m hashbrown v0.17.1
[1m[92m   Compiling[0m zlib-rs v0.6.8
[1m[92m   Compiling[0m arrayvec v0.7.8
[1m[92m   Compiling[0m zerocopy v0.8.61
[1m[92m   Compiling[0m objc2 v0.6.5
[1m[92m   Compiling[0m stable_deref_trait v1.2.1
[1m[92m   Compiling[0m miniz_oxide v0.8.9
[1m[92m   Compiling[0m fdeflate v0.3.7
[1m[92m   Compiling[0m syn v3.0.6
[1m[92m   Compiling[0m syn v2.0.119
[1m[92m   Compiling[0m polycool v0.4.0
[1m[92m   Compiling[0m version_check v0.9.5
[1m[92m   Compiling[0m memchr v2.8.3
[1m[92m   Compiling[0m equivalent v1.0.2
[1m[92m   Compiling[0m core-foundation-sys v0.8.7
[1m[92m   Compiling[0m indexmap v2.14.2
[1m[92m   Compiling[0m typenum v1.20.1
[1m[92m   Compiling[0m crossbeam-utils v0.8.23
[1m[92m   Compiling[0m scopeguard v1.2.0
[1m[92m   Compiling[0m linebender_resource_handle v0.1.1
[1m[92m   Compiling[0m weezl v0.1.12
[1m[92m   Compiling[0m zmij v1.0.23
[1m[92m   Compiling[0m zune-core v0.5.3
[1m[92m   Compiling[0m quick-error v2.0.1
[1m[92m   Compiling[0m zune-jpeg v0.5.15
[1m[92m   Compiling[0m unicode-segmentation v1.13.3
[1m[92m   Compiling[0m byteorder-lite v0.1.0
[1m[92m   Compiling[0m objc2-core-foundation v0.3.2
[1m[92m   Compiling[0m block2 v0.6.2
[1m[92m   Compiling[0m cfg_aliases v0.2.2
[1m[92m   Compiling[0m uuid v1.27.0
[1m[92m   Compiling[0m crossbeam-epoch v0.9.21
[1m[92m   Compiling[0m color_quant v1.1.0
[1m[92m   Compiling[0m itoa v1.0.18
[1m[92m   Compiling[0m writeable v0.6.4
[1m[92m   Compiling[0m gif v0.14.2
[1m[92m   Compiling[0m image-webp v0.2.4
[1m[92m   Compiling[0m unicode-bidi v0.3.18
[1m[92m   Compiling[0m serde_json v1.0.154
[1m[92m   Compiling[0m crossbeam-deque v0.8.8
[1m[92m   Compiling[0m litemap v0.8.3
[1m[92m   Compiling[0m euclid v0.22.14
[1m[92m   Compiling[0m rayon-core v1.13.0
[1m[92m   Compiling[0m flate2 v1.1.10
[1m[92m   Compiling[0m pxfm v0.1.30
[1m[92m   Compiling[0m fax v0.2.7
[1m[92m   Compiling[0m either v1.19.0
[1m[92m   Compiling[0m fearless_simd v0.4.1
[1m[92m   Compiling[0m png v0.18.1
[1m[92m   Compiling[0m zerocopy-derive v0.8.61
[1m[92m   Compiling[0m objc2-foundation v0.3.2
[1m[92m   Compiling[0m guillotiere v0.7.0
[1m[92m   Compiling[0m objc2-core-graphics v0.3.2
[1m[92m   Compiling[0m hybrid-array v0.4.15
[1m[92m   Compiling[0m synstructure v0.14.0
[1m[92m   Compiling[0m crossbeam-channel v0.5.17
[1m[92m   Compiling[0m parking_lot_core v0.9.12
[1m[92m   Compiling[0m base64 v0.23.1
[1m[92m   Compiling[0m rayon v1.12.0
[1m[92m   Compiling[0m thread_local v1.1.10
[1m[92m   Compiling[0m ordered-channel v1.2.0
[1m[92m   Compiling[0m serde_derive v1.0.229
[1m[92m   Compiling[0m bytemuck_derive v1.12.1
[1m[92m   Compiling[0m thiserror-impl v2.0.21
[1m[92m   Compiling[0m zerofrom-derive v0.1.8
[1m[92m   Compiling[0m yoke-derive v0.8.4
[1m[92m   Compiling[0m zerofrom v0.1.8
[1m[92m   Compiling[0m bytemuck v1.25.2
[1m[92m   Compiling[0m zerovec-derive v0.11.7
[1m[92m   Compiling[0m yoke v0.8.4
[1m[92m   Compiling[0m displaydoc v0.2.7
[1m[92m   Compiling[0m font-types v0.12.6
[1m[92m   Compiling[0m color v0.3.3
[1m[92m   Compiling[0m read-fonts v0.41.0
[1m[92m   Compiling[0m moxcms v0.8.1
[1m[92m   Compiling[0m cobs v0.3.0
[1m[92m   Compiling[0m shlex v2.0.1
[1m[92m   Compiling[0m find-msvc-tools v0.1.14
[1m[92m   Compiling[0m cc v1.6.0
[1m[92m   Compiling[0m lock_api v0.4.14
[1m[92m   Compiling[0m zeroize v1.9.1
[1m[92m   Compiling[0m bytes v1.12.1
[1m[92m   Compiling[0m crypto-common v0.2.2
[1m[92m   Compiling[0m ring v0.17.14
[1m[92m   Compiling[0m smallvec v1.16.2
[1m[92m   Compiling[0m zerovec v0.11.9
[1m[92m   Compiling[0m postcard v1.1.3
[1m[92m   Compiling[0m kurbo v0.13.1
[1m[92m   Compiling[0m parking_lot v0.12.5
[1m[92m   Compiling[0m profiling v1.0.18
[1m[92m   Compiling[0m generic-array v0.14.7
[1m[92m   Compiling[0m cmov v0.5.4
[1m[92m   Compiling[0m percent-encoding v2.3.2
[1m[92m   Compiling[0m ctutils v0.4.7
[1m[92m   Compiling[0m rustls-pki-types v1.15.1
[1m[92m   Compiling[0m read-fonts v0.44.0
[1m[92m   Compiling[0m font-types v0.11.3
[1m[92m   Compiling[0m block-buffer v0.12.1
[1m[92m   Compiling[0m tinystr v0.8.4
[1m[92m   Compiling[0m zerotrie v0.2.5
[1m[92m   Compiling[0m potential_utf v0.1.6
[1m[92m   Compiling[0m accesskit v0.25.1
[1m[92m   Compiling[0m icu_locale_core v2.3.0
[1m[92m   Compiling[0m peniko v0.6.1
[1m[92m   Compiling[0m half v2.7.1
[1m[92m   Compiling[0m vello_common v0.2.0
[1m[92m   Compiling[0m ahash v0.8.12
[1m[92m   Compiling[0m getrandom v0.2.17
[1m[92m   Compiling[0m icu_properties_data v2.3.0
[1m[92m   Compiling[0m bumpalo v3.20.3
[1m[92m   Compiling[0m winnow v1.0.4
[1m[92m   Compiling[0m tiff v0.11.3
[1m[92m   Compiling[0m icu_normalizer_data v2.3.0
[1m[92m   Compiling[0m rustversion v1.0.23
[1m[92m   Compiling[0m objc-sys v0.3.5
[1m[92m   Compiling[0m const-oid v0.10.2
[1m[92m   Compiling[0m unicode-general-category v1.1.0
[1m[92m   Compiling[0m web-time v1.1.0
[1m[92m   Compiling[0m untrusted v0.9.0
[1m[92m   Compiling[0m utf8_iter v1.0.4
[1m[92m   Compiling[0m alloc-no-stdlib v2.0.4
[1m[92m   Compiling[0m rustc-hash v2.1.3
[1m[92m   Compiling[0m raw-window-handle v0.6.2
[1m[92m   Compiling[0m alloc-stdlib v0.2.4
[1m[92m   Compiling[0m icu_collections v2.3.0
[1m[92m   Compiling[0m digest v0.11.3
[1m[92m   Compiling[0m toml_parser v1.1.3+spec-1.1.0
[1m[92m   Compiling[0m icu_provider v2.3.1
[1m[92m   Compiling[0m read-fonts v0.39.2
[1m[92m   Compiling[0m emath v0.37.0 (https://github.com/storytold/egui.git?rev=6d518fc799681571963842f95b55a6b68431b15a#6d518fc7)
[1m[92m   Compiling[0m image v0.25.10
[1m[92m   Compiling[0m serde_spanned v1.1.1
[1m[92m   Compiling[0m toml_datetime v1.1.1+spec-1.1.0
[1m[92m   Compiling[0m iana-time-zone v0.1.65
[1m[92m   Compiling[0m cpufeatures v0.3.1
[1m[92m   Compiling[0m httparse v1.10.1
[1m[92m   Compiling[0m rustls v0.23.46
[1m[92m   Compiling[0m rustix v1.1.5
[1m[92m   Compiling[0m chrono v0.4.45
[1m[92m   Compiling[0m toml v1.1.6+spec-1.1.0
[1m[92m   Compiling[0m ecolor v0.37.0 (https://github.com/storytold/egui.git?rev=6d518fc799681571963842f95b55a6b68431b15a#6d518fc7)
[1m[92m   Compiling[0m brotli-decompressor v5.0.3
[1m[92m   Compiling[0m read-fonts v0.43.3
[1m[92m   Compiling[0m security-framework-sys v2.17.0
[1m[92m   Compiling[0m core-foundation v0.10.1
[1m[92m   Compiling[0m rustls-webpki v0.103.16
[1m[92m   Compiling[0m errno v0.3.14
[1m[92m   Compiling[0m utf16_iter v1.0.5
[1m[92m   Compiling[0m epaint_default_fonts v0.37.0 (https://github.com/storytold/egui.git?rev=6d518fc799681571963842f95b55a6b68431b15a#6d518fc7)
[1m[92m   Compiling[0m subtle v2.6.1
[1m[92m   Compiling[0m write16 v1.0.0
[1m[92m   Compiling[0m self_cell v1.3.0
[1m[92m   Compiling[0m tinyvec v1.13.3
[1m[92m   Compiling[0m nohash-hasher v0.2.0
[1m[92m   Compiling[0m getrandom v0.3.4
[1m[92m   Compiling[0m unicode-properties v0.1.4
[1m[92m   Compiling[0m rustc-hash v1.1.0
[1m[92m   Compiling[0m craft-proof v0.1.0 (https://github.com/storytold/craft-libs?rev=01315d9c92b5b0e69082d35ca56099461a1efd45#01315d9c)
[1m[92m   Compiling[0m wordcraft-fonts v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/fonts)
[1m[92m   Compiling[0m skrifa v0.44.0
[1m[92m   Compiling[0m wordcraft-geom v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/geom)
[1m[92m   Compiling[0m harfrust v0.12.0
[1m[92m   Compiling[0m unicode-normalization v0.1.26
[1m[92m   Compiling[0m naga-types v30.0.1
[1m[92m   Compiling[0m wordcraft-doc v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/doc)
[1m[92m   Compiling[0m glifo v0.3.0
[1m[92m   Compiling[0m vello_cpu v0.2.0
[1m[92m   Compiling[0m skrifa v0.47.0
[1m[92m   Compiling[0m harfrust v0.13.3
[1m[92m   Compiling[0m epaint v0.37.0 (https://github.com/storytold/egui.git?rev=6d518fc799681571963842f95b55a6b68431b15a#6d518fc7)
[1m[92m   Compiling[0m skrifa v0.42.1
[1m[92m   Compiling[0m write-fonts v0.48.1
[1m[92m   Compiling[0m icu_normalizer v2.3.0
[1m[92m   Compiling[0m security-framework v3.7.0
[1m[92m   Compiling[0m wuff v0.2.9
[1m[92m   Compiling[0m encoding_rs v0.8.42
[1m[92m   Compiling[0m objc2 v0.5.3
[1m[92m   Compiling[0m icu_properties v2.3.0
[1m[92m   Compiling[0m block-buffer v0.10.4
[1m[92m   Compiling[0m crypto-common v0.1.7
[1m[92m   Compiling[0m wordcraft-metafile v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/metafile)
[1m[92m   Compiling[0m objc2-app-kit v0.3.2
[1m[92m   Compiling[0m http v1.5.0
[1m[92m   Compiling[0m inout v0.2.2
[1m[92m   Compiling[0m itertools v0.15.0
[1m[92m   Compiling[0m naga v30.0.1
[1m[92m   Compiling[0m unicode-width v0.2.2
[1m[92m   Compiling[0m arrayref v0.3.9
[1m[92m   Compiling[0m ryu v1.0.23
[1m[92m   Compiling[0m unicode-script v0.5.8
[1m[92m   Compiling[0m fnv v1.0.7
[1m[92m   Compiling[0m strict-num v0.1.1
[1m[92m   Compiling[0m bit-vec v0.9.1
[1m[92m   Compiling[0m tiny-skia-path v0.12.0
[1m[92m   Compiling[0m bit-set v0.10.0
[1m[92m   Compiling[0m ureq-proto v0.6.5
[1m[92m   Compiling[0m cfb v0.15.0
[1m[92m   Compiling[0m egui v0.37.0 (https://github.com/storytold/egui.git?rev=6d518fc799681571963842f95b55a6b68431b15a#6d518fc7)
[1m[92m   Compiling[0m pdf-writer v0.15.0
[1m[92m   Compiling[0m codespan-reporting v0.13.1
[1m[92m   Compiling[0m cipher v0.5.2
[1m[92m   Compiling[0m block2 v0.5.1
[1m[92m   Compiling[0m digest v0.10.7
[1m[92m   Compiling[0m rustls-platform-verifier v0.7.1
[1m[92m   Compiling[0m sha1 v0.11.0
[1m[92m   Compiling[0m zopfli v0.8.3
[1m[92m   Compiling[0m webpki-roots v1.0.11
[1m[92m   Compiling[0m objc2-metal v0.3.2
[1m[92m   Compiling[0m objc2-core-text v0.3.2
[1m[92m   Compiling[0m subsetter v0.2.6
[1m[92m   Compiling[0m float-cmp v0.9.0
[1m[92m   Compiling[0m memmap2 v0.9.11
[1m[92m   Compiling[0m cpufeatures v0.2.17
[1m[92m   Compiling[0m filetime v0.2.29
[1m[92m   Compiling[0m siphasher v1.0.4
[1m[92m   Compiling[0m base64 v0.22.1
[1m[92m   Compiling[0m multiversion_no_op v1.0.0
[1m[92m   Compiling[0m static_assertions v1.1.0
[1m[92m   Compiling[0m cpubits v0.1.1
[1m[92m   Compiling[0m xmp-writer v0.3.3
[1m[92m   Compiling[0m unicode-linebreak v0.1.5
[1m[92m   Compiling[0m dispatch v0.2.0
[1m[92m   Compiling[0m simdutf8 v0.1.5
[1m[92m   Compiling[0m utf8-zero v0.8.1
[1m[92m   Compiling[0m parlance v0.1.1
[1m[92m   Compiling[0m imagesize v0.14.0
[1m[92m   Compiling[0m krilla v0.8.2 (https://github.com/storytold/craft-libs?rev=6e03f65bf45181db77ba6229716e6624db9eb25b#6e03f65b)
[1m[92m   Compiling[0m fontique v0.11.1
[1m[92m   Compiling[0m ureq v3.5.0
[1m[92m   Compiling[0m objc2-foundation v0.2.2
[1m[92m   Compiling[0m objc2-quartz-core v0.3.2
[1m[92m   Compiling[0m wordcraft-layout v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/layout)
[1m[92m   Compiling[0m aes v0.9.3
[1m[92m   Compiling[0m wgpu-types v30.0.1
[1m[92m   Compiling[0m tar v0.4.46
[1m[92m   Compiling[0m sha2 v0.10.9
[1m[92m   Compiling[0m zip v3.0.0
[1m[92m   Compiling[0m sha2 v0.11.1
[1m[92m   Compiling[0m hmac v0.13.0
[1m[92m   Compiling[0m foreign-types-macros v0.2.4
[1m[92m   Compiling[0m wgpu-hal v30.0.1
[1m[92m   Compiling[0m aho-corasick v1.1.5
[1m[92m   Compiling[0m quick-xml v0.41.0
[1m[92m   Compiling[0m core-foundation v0.9.4
[1m[92m   Compiling[0m icu_locale_fallback_data v2.3.0
[1m[92m   Compiling[0m regex-syntax v0.8.11
[1m[92m   Compiling[0m bitflags v1.3.2
[1m[92m   Compiling[0m toml_writer v1.1.2+spec-1.1.0
[1m[92m   Compiling[0m foreign-types-shared v0.3.1
[1m[92m   Compiling[0m foreign-types v0.5.0
[1m[92m   Compiling[0m core-graphics-types v0.1.3
[1m[92m   Compiling[0m objc2-app-kit v0.2.2
[1m[92m   Compiling[0m craft-pdf v0.1.0 (https://github.com/storytold/craft-libs?rev=6e03f65bf45181db77ba6229716e6624db9eb25b#6e03f65b)
[1m[92m   Compiling[0m regex-automata v0.4.18
[1m[92m   Compiling[0m wgpu-naga-bridge v30.0.1
[1m[92m   Compiling[0m raw-window-metal v1.1.0
[1m[92m   Compiling[0m chardetng v1.0.0
[1m[92m   Compiling[0m craft-font-catalog v0.1.0 (https://github.com/storytold/craft-libs?rev=762a06a4c6b48b522b7d4de84a87917ef90265e6#762a06a4)
[1m[92m   Compiling[0m craft-atomic v0.1.0 (https://github.com/storytold/craft-libs?rev=762a06a4c6b48b522b7d4de84a87917ef90265e6#762a06a4)
[1m[92m   Compiling[0m winit v0.30.13 (https://github.com/storytold/winit.git?rev=a517b3846ee8457d84ee4975110bfda6797c44dc#a517b384)
[1m[92m   Compiling[0m libloading v0.8.9
[1m[92m   Compiling[0m pin-project-lite v0.2.17
[1m[92m   Compiling[0m tracing-core v0.1.36
[1m[92m   Compiling[0m ruzstd v0.9.1
[1m[92m   Compiling[0m regex v1.13.1
[1m[92m   Compiling[0m craft-font-store v0.1.0 (https://github.com/storytold/craft-libs?rev=762a06a4c6b48b522b7d4de84a87917ef90265e6#762a06a4)
[1m[92m   Compiling[0m tracing v0.1.44
[1m[92m   Compiling[0m wordcraft-formats v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/formats)
[1m[92m   Compiling[0m wordcraft-pdf v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/pdf)
[1m[92m   Compiling[0m core-graphics v0.23.2
[1m[92m   Compiling[0m wordcraft-docx v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/docx)
[1m[92m   Compiling[0m wordcraft-render v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/render)
[1m[92m   Compiling[0m wordcraft-docbin v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/docbin)
[1m[92m   Compiling[0m idna_adapter v1.2.2
[1m[92m   Compiling[0m fixed_decimal v0.7.3
[1m[92m   Compiling[0m wgpu-core v30.0.1
[1m[92m   Compiling[0m getrandom v0.4.3
[1m[92m   Compiling[0m dpi v0.1.2
[1m[92m   Compiling[0m smol_str v0.2.2
[1m[92m   Compiling[0m cursor-icon v1.2.0
[1m[92m   Compiling[0m litrs v1.0.0
[1m[92m   Compiling[0m document-features v0.2.12
[1m[92m   Compiling[0m idna v1.1.0
[1m[92m   Compiling[0m wgpu-core-deps-apple v30.0.1
[1m[92m   Compiling[0m icu_locale_fallback v2.3.0
[1m[92m   Compiling[0m accesskit_consumer v0.39.1
[1m[92m   Compiling[0m form_urlencoded v1.2.2
[1m[92m   Compiling[0m wgpu v30.0.1
[1m[92m   Compiling[0m time-core v0.1.9
[1m[92m   Compiling[0m sys-locale v0.3.2
[1m[92m   Compiling[0m num-conv v0.2.2
[1m[92m   Compiling[0m powerfmt v0.2.1
[1m[92m   Compiling[0m deranged v0.5.9
[1m[92m   Compiling[0m url v2.5.8
[1m[92m   Compiling[0m time v0.3.55
[1m[92m   Compiling[0m accesskit_macos v0.27.1
[1m[92m   Compiling[0m icu_provider_adapters v2.3.0
[1m[92m   Compiling[0m icu_decimal v2.3.0
[1m[92m   Compiling[0m icu_plurals v2.3.0
[1m[92m   Compiling[0m icu_provider_blob v2.3.0
[1m[92m   Compiling[0m enum-map-derive v1.0.1
[1m[92m   Compiling[0m quick-xml v0.42.0
[1m[92m   Compiling[0m fastrand v2.5.0
[1m[92m   Compiling[0m tempfile v3.27.0
[1m[92m   Compiling[0m craft-i18n v0.1.0 (https://github.com/storytold/craft-libs?rev=92d392cff132eaf53e13afff77f38b5c11b73aa0#92d392cf)
[1m[92m   Compiling[0m enum-map v3.1.0
[1m[92m   Compiling[0m accesskit_winit v0.34.1
[1m[92m   Compiling[0m wordcraft-ui-egui v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/ui-egui)
[1m[92m   Compiling[0m webbrowser v1.2.4
[1m[92m   Compiling[0m winresource v0.1.34
[1m[92m   Compiling[0m arboard v3.7.0
[1m[92m   Compiling[0m type-map v0.5.1
[1m[92m   Compiling[0m semver v1.0.28
[1m[92m   Compiling[0m plist v1.10.3
[1m[92m   Compiling[0m wordcraft-control-key v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/control-key)
[1m[92m   Compiling[0m rfd v0.17.2
[1m[92m   Compiling[0m craft-fonts-build v0.1.0 (https://github.com/storytold/craft-libs?rev=92d392cff132eaf53e13afff77f38b5c11b73aa0#92d392cf)
[1m[92m   Compiling[0m egui-winit v0.37.0 (https://github.com/storytold/egui.git?rev=6d518fc799681571963842f95b55a6b68431b15a#6d518fc7)
[1m[92m   Compiling[0m wordcraft-engine v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/engine)
[1m[92m   Compiling[0m craft-update v0.1.0 (https://github.com/storytold/craft-libs?rev=6e03f65bf45181db77ba6229716e6624db9eb25b#6e03f65b)
[1m[92m   Compiling[0m craft-ui v0.1.0 (https://github.com/storytold/craft-libs?rev=92d392cff132eaf53e13afff77f38b5c11b73aa0#92d392cf)
[1m[92m   Compiling[0m wordcraft v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/apps/wordcraft)
[1m[92m   Compiling[0m egui_extras v0.37.0 (https://github.com/storytold/egui.git?rev=6d518fc799681571963842f95b55a6b68431b15a#6d518fc7)
[1m[92m   Compiling[0m craft-window v0.1.0 (https://github.com/storytold/craft-libs?rev=92d392cff132eaf53e13afff77f38b5c11b73aa0#92d392cf)
[1m[92m   Compiling[0m dispatch2 v0.3.1
[1m[92m   Compiling[0m pollster v1.0.1
[1m[92m   Compiling[0m craft-winprint-gdi v0.1.0 (https://github.com/storytold/winprint.rs?rev=417ac3c4d14d3da5485a99c7d5ce8f05664ec312#417ac3c4)
[1m[92m   Compiling[0m craft-print v0.1.0 (https://github.com/storytold/craft-libs?rev=a3e0b5a9440d18f19422a9dca13516747b7d3181#a3e0b5a9)
[1m[92m   Compiling[0m fmv-macos-events v0.1.0
[1m[92m   Compiling[0m egui-wgpu v0.37.0 (https://github.com/storytold/egui.git?rev=6d518fc799681571963842f95b55a6b68431b15a#6d518fc7)
[1m[92m   Compiling[0m eframe v0.37.0 (https://github.com/storytold/egui.git?rev=6d518fc799681571963842f95b55a6b68431b15a#6d518fc7)
[1m[92m   Compiling[0m wordcraft-zotero v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/zotero)
[1m[92m   Compiling[0m wordcraft-mcp v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/mcp)
[1m[92m   Compiling[0m wordcraft-cli v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/apps/wordcraft-cli)
[1m[92m    Finished[0m `release` profile [optimized] target(s) in 21m 20s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 21 minutes 21 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing cargoCheckHook
cargoCheckHook flags: -j 10 --profile release --target aarch64-apple-darwin --offline --package=wordcraft-cli --
[1m[92m   Compiling[0m log v0.4.34
[1m[92m   Compiling[0m num-traits v0.2.19
[1m[92m   Compiling[0m syn v3.0.6
[1m[92m   Compiling[0m hashbrown v0.17.1
[1m[92m   Compiling[0m half v2.7.1
[1m[92m   Compiling[0m objc2-core-foundation v0.3.2
[1m[92m   Compiling[0m rustix v1.1.5
[1m[92m   Compiling[0m objc2-foundation v0.3.2
[1m[92m   Compiling[0m either v1.19.0
[1m[92m   Compiling[0m sys-locale v0.3.2
[1m[92m   Compiling[0m zopfli v0.8.3
[1m[92m   Compiling[0m craft-proof v0.1.0 (https://github.com/storytold/craft-libs?rev=01315d9c92b5b0e69082d35ca56099461a1efd45#01315d9c)
[1m[92m   Compiling[0m rayon v1.12.0
[1m[92m   Compiling[0m tiff v0.11.3
[1m[92m   Compiling[0m objc2-core-text v0.3.2
[1m[92m   Compiling[0m ureq-proto v0.6.5
[1m[92m   Compiling[0m rustls v0.23.46
[1m[92m   Compiling[0m indexmap v2.14.2
[1m[92m   Compiling[0m moxcms v0.8.1
[1m[92m   Compiling[0m euclid v0.22.14
[1m[92m   Compiling[0m chrono v0.4.45
[1m[92m   Compiling[0m float-cmp v0.9.0
[1m[92m   Compiling[0m guillotiere v0.7.0
[1m[92m   Compiling[0m zip v3.0.0
[1m[92m   Compiling[0m craft-atomic v0.1.0 (https://github.com/storytold/craft-libs?rev=762a06a4c6b48b522b7d4de84a87917ef90265e6#762a06a4)
[1m[92m   Compiling[0m synstructure v0.14.0
[1m[92m   Compiling[0m bytemuck_derive v1.12.1
[1m[92m   Compiling[0m serde_derive v1.0.229
[1m[92m   Compiling[0m thiserror-impl v2.0.21
[1m[92m   Compiling[0m zerofrom-derive v0.1.8
[1m[92m   Compiling[0m zerofrom v0.1.8
[1m[92m   Compiling[0m yoke-derive v0.8.4
[1m[92m   Compiling[0m bytemuck v1.25.2
[1m[92m   Compiling[0m thiserror v2.0.21
[1m[92m   Compiling[0m yoke v0.8.4
[1m[92m   Compiling[0m font-types v0.12.6
[1m[92m   Compiling[0m font-types v0.11.3
[1m[92m   Compiling[0m color v0.3.3
[1m[92m   Compiling[0m tiny-skia-path v0.12.0
[1m[92m   Compiling[0m read-fonts v0.39.2
[1m[92m   Compiling[0m read-fonts v0.44.0
[1m[92m   Compiling[0m read-fonts v0.41.0
[1m[92m   Compiling[0m read-fonts v0.43.3
[1m[92m   Compiling[0m serde v1.0.229
[1m[92m   Compiling[0m smallvec v1.16.2
[1m[92m   Compiling[0m kurbo v0.13.1
[1m[92m   Compiling[0m image v0.25.10
[1m[92m   Compiling[0m wordcraft-metafile v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/metafile)
[1m[92m   Compiling[0m peniko v0.6.1
[1m[92m   Compiling[0m vello_common v0.2.0
[1m[92m   Compiling[0m ureq v3.5.0
[1m[92m   Compiling[0m wordcraft-geom v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/geom)
[1m[92m   Compiling[0m skrifa v0.47.0
[1m[92m   Compiling[0m wordcraft-doc v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/doc)
[1m[92m   Compiling[0m harfrust v0.13.3
[1m[92m   Compiling[0m write-fonts v0.48.1
[1m[92m   Compiling[0m skrifa v0.42.1
[1m[92m   Compiling[0m skrifa v0.44.0
[1m[92m   Compiling[0m fontique v0.11.1
[1m[92m   Compiling[0m wordcraft-fonts v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/fonts)
[1m[92m   Compiling[0m craft-font-catalog v0.1.0 (https://github.com/storytold/craft-libs?rev=762a06a4c6b48b522b7d4de84a87917ef90265e6#762a06a4)
[1m[92m   Compiling[0m glifo v0.3.0
[1m[92m   Compiling[0m craft-font-store v0.1.0 (https://github.com/storytold/craft-libs?rev=762a06a4c6b48b522b7d4de84a87917ef90265e6#762a06a4)
[1m[92m   Compiling[0m vello_cpu v0.2.0
[1m[92m   Compiling[0m subsetter v0.2.6
[1m[92m   Compiling[0m krilla v0.8.2 (https://github.com/storytold/craft-libs?rev=6e03f65bf45181db77ba6229716e6624db9eb25b#6e03f65b)
[1m[92m   Compiling[0m wordcraft-layout v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/layout)
[1m[92m   Compiling[0m wordcraft-formats v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/formats)
[1m[92m   Compiling[0m wordcraft-docbin v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/docbin)
[1m[92m   Compiling[0m wordcraft-docx v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/docx)
[1m[92m   Compiling[0m craft-pdf v0.1.0 (https://github.com/storytold/craft-libs?rev=6e03f65bf45181db77ba6229716e6624db9eb25b#6e03f65b)
[1m[92m   Compiling[0m wordcraft-render v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/render)
[1m[92m   Compiling[0m wordcraft-pdf v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/pdf)
[1m[92m   Compiling[0m wordcraft-engine v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/engine)
[1m[92m   Compiling[0m wordcraft-zotero v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/zotero)
[1m[92m   Compiling[0m wordcraft-mcp v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/crates/mcp)
[1m[92m   Compiling[0m wordcraft-cli v0.18.0 (/nix/var/nix/builds/nix-65992-2502320623/source/apps/wordcraft-cli)
[1m[92m    Finished[0m `release` profile [optimized] target(s) in 8m 39s
[1m[92m     Running[0m unittests src/main.rs (target/aarch64-apple-darwin/release/deps/wordcraft_cli-5eadb3b5955cc8b0)

running 34 tests
test automation_args::tests::explicit_dash_folder_and_relative_dash_folder_are_valid ... [32mok(B[m
test automation_args::tests::invalid_operands_leave_roots_unchanged ... [32mok(B[m
test automation_args::tests::roots_are_taken_once_and_other_arguments_are_left ... [32mok(B[m
test tests::an_option_value_is_never_read_as_a_path ... [32mok(B[m
test tests::a_password_file_loses_only_its_trailing_newline ... [32mok(B[m
test tests::a_missing_password_file_is_named_without_the_password ... [32mok(B[m
test tests::automation_root_flags_reject_bad_operands_and_missing_folders ... [32mok(B[m
test tests::automation_roots_are_an_error_with_connect ... [32mok(B[m
test tests::help_or_h_after_a_subcommand_asks_for_the_usage ... [32mok(B[m
test tests::invisible_characters_are_escaped_and_json_lines_still_parse_back ... [32mok(B[m
test tests::automation_root_flags_are_taken_out_of_the_mcp_arguments ... [32mok(B[m
test tests::peer_text_stays_on_one_visible_line ... [32mok(B[m
test tests::render_rejects_missing_or_invalid_page_and_scale ... [32mok(B[m
test tests::run_rejects_missing_or_invalid_page_and_scale ... [32mok(B[m
test tests::script_parse_resolves_paths_against_the_base ... [32mok(B[m
test tests::author_flag_cannot_claim_a_named_exception_after_protection ... [32mok(B[m
test tests::script_reads_from_a_stream_and_caps_its_size ... [32mok(B[m
test tests::script_value_missing_is_reported ... [32mok(B[m
test tests::script_rejects_junk_empty_missing_and_huge_input ... [32mok(B[m
test tests::only_the_opened_file_may_be_other_than_unicode ... [32mok(B[m
test tests::author_flag_names_the_headless_session ... [32mok(B[m
test tests::convert_rejects_malformed_format_options_before_file_access ... [32mok(B[m
test tests::script_failure_names_the_command_and_writes_nothing ... [32mok(B[m
test tests::the_password_comes_from_an_option_a_file_or_the_environment ... [32mok(B[m
test tests::text_keeps_bullet_and_number_labels ... [32mok(B[m
test tests::unknown_options_are_rejected_before_file_access ... [32mok(B[m
test tests::usage_lists_exactly_the_subcommands ... [32mok(B[m
test tests::validators_accept_only_the_documented_options ... [32mok(B[m
test tests::script_with_a_folder_as_output_writes_no_output ... [32mok(B[m
test tests::script_with_a_bad_output_writes_no_output ... [32mok(B[m
test tests::script_commands_run_before_cmd_flags ... [32mok(B[m
test tests::command_line_template_wins_over_the_scripts_file ... [32mok(B[m
test tests::script_builds_a_document_and_saves_docx_and_pdf_relative_to_the_script ... [32mok(B[m
{"bytes":554497,"height":1584,"path":"/nix/var/nix/builds/nix-65992-2502320623/wc-cli-render-95006/out_default.png","width":1224}
{"bytes":554497,"height":1584,"path":"/nix/var/nix/builds/nix-65992-2502320623/wc-cli-render-95006/out_valid.png","width":1224}
{"bytes":224379,"height":792,"path":"/nix/var/nix/builds/nix-65992-2502320623/wc-cli-render-95006/out_reordered.png","width":612}
test tests::render_and_run_valid_options_and_defaults_produce_files ... [32mok(B[m

test result: [32mok(B[m. 34 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.46s

[1m[92m     Running[0m tests/documents.rs (target/aarch64-apple-darwin/release/deps/documents-efba450488708220)

running 1 test
test run_saves_the_document_opened_last ... [32mok(B[m

test result: [32mok(B[m. 1 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.61s

[1m[92m     Running[0m tests/it/main.rs (target/aarch64-apple-darwin/release/deps/it-86ff1ba4cc048f4e)

running 25 tests
test closed_stdout::mcp_server_ends_cleanly_when_its_client_closes_stdout ... [32mok(B[m
test help::misspelled_options_and_unknown_commands_still_fail ... [32mok(B[m
test closed_stdout::commands_json_into_a_closed_pipe_exits_quietly ... [32mok(B[m
test help::help_comes_before_opening_files_and_folders ... [32mok(B[m
test picture_then_typing::typing_after_insert_picture_keeps_it_in_the_saved_file ... [32mok(B[m
test convert_region::html_converts_onto_the_region_paper ... [32mok(B[m
test strict::a_picture_target_with_a_newline_and_a_bidi_override_cannot_forge_a_report_line ... [32mok(B[m
test convert_fields::convert_refresh_is_opt_in ... [32mok(B[m
test strict::a_metafile_page_background_fails_strict_for_png_but_not_for_pdf ... [32mok(B[m
test convert_region::every_run_session_follows_the_region ... [32mok(B[m
test convert_fields::convert_protected_document_with_update_fields_skips_with_warning ... [32mok(B[m
test help::every_subcommand_prints_usage_for_help_and_h ... [32mok(B[m
test strict::bad_input_exits_1_with_the_usual_message_with_and_without_strict ... [32mok(B[m
test strict::run_with_strict_cannot_forge_an_error_line_either ... [32mok(B[m
test strict::strict_with_another_output_type_exits_1_before_the_input_is_read ... [32mok(B[m
test strict::an_external_picture_target_is_never_fetched_and_is_reported_under_strict ... [32mok(B[m
test strict::a_corrupt_header_picture_fails_strict_naming_the_part_and_the_header ... [32mok(B[m
test strict::a_real_png_in_a_header_passes_strict ... [32mok(B[m
test strict::usage_errors_keep_their_line_breaks ... [32mok(B[m
test strict::render_strict_refuses_a_corrupt_header_picture_and_bad_input_still_exits_1 ... [32mok(B[m
test text_tracked::text_omits_tracked_deletions ... [32mok(B[m
test strict::multilingual_names_pass_strict ... [32mok(B[m
test strict::render_strict_refuses_an_uncovered_character_on_the_page_with_no_stdout_or_file ... [31mFAILED(B[m
test strict::a_character_in_a_metafile_pictures_text_fails_strict_like_the_pages_own ... [31mFAILED(B[m
test strict::an_uncovered_code_point_fails_strict_with_a_report_and_no_file ... [31mFAILED(B[m

failures:

---- strict::render_strict_refuses_an_uncovered_character_on_the_page_with_no_stdout_or_file stdout ----

thread 'strict::render_strict_refuses_an_uncovered_character_on_the_page_with_no_stdout_or_file' (10297483) panicked at apps/wordcraft-cli/tests/it/strict.rs:63:10:
the host has faces covering all of plane 4

---- strict::a_character_in_a_metafile_pictures_text_fails_strict_like_the_pages_own stdout ----

thread 'strict::a_character_in_a_metafile_pictures_text_fails_strict_like_the_pages_own' (10297394) panicked at apps/wordcraft-cli/tests/it/strict.rs:63:10:
the host has faces covering all of plane 4
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- strict::an_uncovered_code_point_fails_strict_with_a_report_and_no_file stdout ----

thread 'strict::an_uncovered_code_point_fails_strict_with_a_report_and_no_file' (10297436) panicked at apps/wordcraft-cli/tests/it/strict.rs:63:10:
the host has faces covering all of plane 4


failures:
    strict::a_character_in_a_metafile_pictures_text_fails_strict_like_the_pages_own
    strict::an_uncovered_code_point_fails_strict_with_a_report_and_no_file
    strict::render_strict_refuses_an_uncovered_character_on_the_page_with_no_stdout_or_file

test result: [31mFAILED(B[m. 22 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 3.33s

[1m[91merror[0m: test failed, to rerun pass `-p wordcraft-cli --test it`
```

### Additional context

https://github.com/storytold/wordcraft/issues/6630#issuecomment-6888749626

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.3.0, macOS 27.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.36.0pre20261106_9a873a5`
 - nixpkgs: `/nix/store/a1qbkr9xxv1kyib230kxlamy22dpnxxd-source`

### Notify maintainers

@sophronesis 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/590982
