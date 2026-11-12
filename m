From: "youvegotmoxie" <youvegotmoxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: viddy
Date: Thu, 12 Nov 2026 01:08:32 +0000
Message-ID: <586984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586984
X-GitHub-Login: youvegotmoxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Try installing `viddy` using nixpkgs-unstable

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
b468a6369f0a8,libfutures_executor-86209180930eb601,libfutures_util-30757fdcc22f2370,libfutures_io-4ff155b856f98a3a,libslab-7eea857a6233372d,libfutures_channel-19dda8c6784a9fa8,libf
utures_sink-2e6e7df832ec911f,libfutures_task-367e5d5170183493,libpin_utils-7c2b0defcfaac588,librusqlite-62b975f04ca88fd0,libfallible_streaming_iterator-3a7b79da7ebeba2e,libfallible
_iterator-c7eba2d028abf4ba,libhashlink-176029eaad7a6e06,liblibsqlite3_sys-a7e73bc7088efd31,libsimilar-6beef0863e5269c8,libdissimilar-ece9d60a2ed75398,libconfig-ba90d8d33e564e06,lib
pathdiff-2fe4bacee415458b,libjson5-8ffd1e3399424ddf,libpest-ef4878adfd7eca24,libucd_trie-5c52c17ceefcb9d8,libron-26f5b9a89e99b412,libbase64-b5a2f8eaedf39a4e,libserde_json-5c36bc8b6
802d2f3,libtoml-5a48ee95b0a8f585,libtoml_edit-b33bf930f51a85dc,libserde_spanned-a092561e40cd7b2f,libindexmap-f01530cf3762a433,libwinnow-bfc67c227f2920c1,libtoml_datetime-ab44229e53
7898cc,libini-661d98828fb1dc42,libordered_multimap-27fa0e8561b8f4f7,libdlv_list-1638f7a7c569bbe9,libyaml_rust2-54dc637cf101ac9b,libencoding_rs-32e141513b420cc9,libarraydeque-fbc401
f9b2e59f12,libhashlink-8dcdcb439fd24302,libhashbrown-b9f354f065014b38,libahash-3b8cc892dacc789c,libzerocopy-5f9fa358655f2be4,libconvert_case-09eff6d668ad457f,libtui_input-198252b7e
0998305,libtui_widget_list-be775145969bd4e5,libansi_to_tui-aacdedc319881607,libsimdutf8-c118e92bba6a76d5,libthiserror-0dd2237241a271d5,libansi_parser-9a2977dc175a8df4,libnom-c91382
582ad3d48f,libheapless-3f749a9c49673281,libhash32-99d2f14368781413,libbyteorder-c63fa241335e5502,libserde_with-72d4e1a3ac32102b,libclap-bb21997f8f5283bb,libclap_builder-08750cba930
78593,libunicode_width-d4a2afb3ddeaa20c,libterminal_size-50da50ee74f9cfd9,librustix-f85c21a2c3db293b,liberrno-1a9e8f438c02a124,libstrsim-ec956a09762319a4,libanstream-2ba4a490ddfdf2
a7,libanstyle_query-4b8bf7a7f200cbcf,libis_terminal_polyfill-d7c7f48077b1283c,libcolorchoice-737d99e65298a625,libanstyle_parse-454c8fbbb63ad5bf,libutf8parse-1336c17037a65180,libuni
case-c73ae72f6d294e48,libclap_lex-f9b85008a4db6c47,libtokio-c139e1c9d11bc34d,libsocket2-2de1b5d2dc2db8b7,libbytes-4a486e652d8e9121,libmio-9c6e9993b990ada5,libratatui-bb1379fbd4cfa6
1d,libunicode_truncate-a6e88a669476b291,libitertools-3b8d95e71a1c8ed1,liblru-78a22baa225284b3,libhashbrown-f9c20bbc5384730b,libfoldhash-37fdccab020db1d5,libequivalent-eef4528767d05
1ad,liballocator_api2-cd3261617189531c,libcassowary-9c9905f4db2924a9,libitertools-39dfda5042c570de,libeither-c7f2375e40cf83e0,libcompact_str-66c18f79631cd97e,libryu-86a2520df244e92
f,libitoa-e037b3dd001c96dc,libstatic_assertions-6fc21a9bf0d4bbb7,libcastaway-f583b148594a0c5e,libunicode_segmentation-63993573c9df34ee,libunicode_width-e9f972bbc438dc4d,libcolor_ey
re-29c56ac3f0c01fea,libcolor_spantrace-8b2615bb35dde940,libtracing_error-522eb7924bf35772,libtracing_subscriber-0b8b3c7417ea4774,libnu_ansi_term-44d06f78d6c715ad,liboverload-4bd41b
0d2b05d0bf,libsharded_slab-b3f56bcc64a2a798,liblazy_static-69214b01c566b907,libmatchers-8f6965c6e838cf78,libregex_automata-4fb33c4a42e7ce08,libregex_syntax-155f5bc14ce95f3b,librege
x-64e6a8902877218c,libregex_automata-ac212bfe899e431e,libregex_syntax-270ae947bba2970f,libthread_local-2e0333ec5a106b4d,libtracing_log-050ee6302ab4077e,libtracing-f07d40fdf4ff256b,
libpin_project_lite-10cea7f37d286a42,libtracing_core-0620bab3c6864cb7,libowo_colors-5292097c1dbd36db,libeyre-357186f9eebfb72a,libindenter-dd5f114455e37085,libonce_cell-3555c14f275c
b6f1,libbacktrace-916bf92854cdbea3,libobject-4c32ad9362dd934c,libmemchr-43010660e8d47c02,libaddr2line-b9deb16b78ec5e75,libgimli-003c5a4340066138,librustc_demangle-1f7da8901bcc9555,
libanstyle-f141f2a9416bfce3,libstrum-82754a5aeb705bc3,libcrossterm-f4af42818b973d10,libbitflags-aeceebd418f5de01,libparking_lot-8f59ff4bd650cf7b,libparking_lot_core-6c73995b2acea14
1,libcfg_if-da3fcce82249ae57,libsmallvec-2a8a85acb6f657e4,liblock_api-66c5069489e29456,libscopeguard-ae53fece9df253cd,libfutures_core-d6153f02a0df15f1,libsignal_hook_mio-366e2e7ab1
581471,libsignal_hook-c2c2583bb3719105,libsignal_hook_registry-f25b9236c35c8574,libmio-f39740396a846870,liblibc-95006e689203de50,liblog-861dec6399bcf5e9,libchrono-52551eb49d2d0f11,
libnum_traits-606d546a3b03f1fe,libiana_time_zone-c6a9a50b76056ef4,libcore_foundation_sys-b4d172f1d7f035df,libserde-6e69a322532bf6aa}.rlib" "<sysroot>/lib/rustlib/aarch64-apple-darw
in/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,l
ibminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-lsqlite3" "-liconv" "-framework" "CoreFoundation" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=14.0.0" "-o" "/nix/var/nix/builds/nix-86930-2435641745/source/target/aarch64-apple-darwin/release/deps/viddy-b83be9df114de5e5" "-Wl,-dead_strip" "-nodefaultlibs" "/nix/var/nix/builds/nix-86930-2435641745/source/target/aarch64-apple-darwin/release/deps/viddy_audit_data.o" "-Wl,-u,_AUDITABLE_VERSION_INFO"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: ld: library not found for -lsqlite3
          clang: error: linker command failed with exit code 1 (use -v to see invocation)


warning: `viddy` (bin "viddy") generated 6 warnings
warning: viddy@1.3.1: Could not find a git repository in '/nix/var/nix/builds/nix-86930-2435641745/source' or in any of its parents within device limits below '/'
warning: viddy@1.3.1: VERGEN_GIT_BRANCH set to default
warning: viddy@1.3.1: VERGEN_GIT_COMMIT_AUTHOR_EMAIL set to default
warning: viddy@1.3.1: VERGEN_GIT_COMMIT_AUTHOR_NAME set to default
warning: viddy@1.3.1: VERGEN_GIT_COMMIT_COUNT set to default
warning: viddy@1.3.1: VERGEN_GIT_COMMIT_DATE set to default
warning: viddy@1.3.1: VERGEN_GIT_COMMIT_MESSAGE set to default
warning: viddy@1.3.1: VERGEN_GIT_COMMIT_TIMESTAMP set to default
warning: viddy@1.3.1: VERGEN_GIT_DESCRIBE overidden
warning: viddy@1.3.1: VERGEN_GIT_SHA set to default
warning: viddy@1.3.1: VERGEN_GIT_DIRTY set to default
error: could not compile `viddy` (bin "viddy") due to 1 previous error; 6 warnings emitted
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/22wgynxys0wkin1s3g38y9fghidikm0w-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/586984
