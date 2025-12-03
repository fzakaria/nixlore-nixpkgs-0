From: "L0L1P0P1" <L0L1P0P1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libsForQt5.qt5.qtwebengine
Date: Wed, 03 Dec 2025 15:45:09 +0000
Message-ID: <467516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467516
X-GitHub-Login: L0L1P0P1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

- ‍‍‍‍`nix-shell -p  libsForQt5.qt5.qtwebengine`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://github.com/NixOS/nixpkgs/actions/runs/19492221133/job/55786765803

### Relevant log output
```console
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5309/24855] CC host/obj/third_party/boringssl/boringssl/x_pubkey.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5310/24855] CC host/obj/third_party/boringssl/boringssl/x_sig.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5311/24855] CC host/obj/third_party/boringssl/boringssl/x509_lu.oK
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5312/24855] CC host/obj/third_party/boringssl/boringssl/x_crl.o[K
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5313/24855] CC host/obj/third_party/boringssl/boringssl/x509_vpm.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5314/24855] CC host/obj/third_party/boringssl/boringssl/pcy_data.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5315/24855] CC host/obj/third_party/boringssl/boringssl/pcy_map.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5316/24855] CC host/obj/third_party/boringssl/boringssl/x_x509a.oK
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5317/24855] CC host/obj/third_party/boringssl/boringssl/pcy_node.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5318/24855] CC host/obj/third_party/boringssl/boringssl/pcy_lib.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5319/24855] CC host/obj/third_party/boringssl/boringssl/x_name.oK
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5320/24855] CC host/obj/third_party/boringssl/boringssl/x_x509.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5321/24855] CC host/obj/third_party/boringssl/boringssl/x_all.oK
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5322/24855] CC host/obj/third_party/boringssl/boringssl/v3_akeya.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5323/24855] CC host/obj/third_party/boringssl/boringssl/pcy_cache.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5324/24855] CC host/obj/third_party/boringssl/boringssl/v3_akey.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5325/24855] CC host/obj/third_party/boringssl/boringssl/v3_bcons.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5326/24855] CC host/obj/third_party/boringssl/boringssl/v3_bitst.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5327/24855] CC host/obj/third_party/boringssl/boringssl/v3_enum.oK
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5328/24855] CC host/obj/third_party/boringssl/boringssl/v3_extku.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5329/24855] CC host/obj/third_party/boringssl/boringssl/v3_ia5.oK
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5330/24855] CC host/obj/third_party/boringssl/boringssl/v3_int.oK
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5331/24855] CC host/obj/third_party/boringssl/boringssl/v3_genn.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5332/24855] CC host/obj/third_party/boringssl/boringssl/v3_ocsp.oK
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5333/24855] CC host/obj/third_party/boringssl/boringssl/v3_info.oK
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5334/24855] CC host/obj/third_party/boringssl/boringssl/pcy_tree.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5335/24855] CC host/obj/third_party/boringssl/boringssl/v3_pcia.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5336/24855] CC host/obj/third_party/boringssl/boringssl/v3_conf.oK
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5337/24855] CC host/obj/third_party/boringssl/boringssl/v3_cpols.oo
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5338/24855] CC host/obj/third_party/boringssl/boringssl/v3_pcons.oo
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5339/24855] CC host/obj/third_party/boringssl/boringssl/v3_pci.o[K
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5340/24855] CC host/obj/third_party/boringssl/boringssl/v3_lib.oo
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5341/24855] CC host/obj/third_party/boringssl/boringssl/v3_crld.olient.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5342/24855] CC host/obj/third_party/boringssl/boringssl/v3_alt.oserver.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5343/24855] CC host/obj/third_party/boringssl/boringssl/v3_ncons.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5344/24855] CC host/obj/third_party/boringssl/boringssl/v3_pmaps.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5345/24855] CC host/obj/third_party/boringssl/boringssl/v3_skey.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5346/24855] CC host/obj/third_party/boringssl/boringssl/v3_prn.otx.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5347/24855] CC host/obj/third_party/boringssl/boringssl/x509_vfy.oK
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5348/24855] CC host/obj/third_party/boringssl/boringssl/v3_purp.oo
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5350/24855] CC host/obj/third_party/boringssl/boringssl/v3_utl.o.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5422/24855] CC obj/third_party/brotli/dec/bit_reader.ossl_lib.o_type_mappings__validator(/build/source/src/toolchain:target)
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5423/24855] CC obj/third_party/brotli/dec/state.orc/front_end/browser_sdk:devtools_entrypoint-bundle-rollup(/build/source/src/toolchain:target)
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5428/24855] CC obj/third_party/brotli/dec/huffman.o/front_end/persistence:devtools_entrypoint-bundle-rollup(/build/source/src/toolchain:target)et)[K
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5457/24855] CC obj/third_party/webrtc/common_audio/third_party/spl_sqrt_floor/spl_sqrt_floor/spl_sqrt_floor.os.stampild/source/src/toolchain:target)
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5496/24855] CC obj/third_party/brotli/dec/decode.oo_frame_i420/i420_buffer.oenerator(/build/source/src/toolchain:target)olchain:target)Kget)
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5512/24855] CXX obj/ui/gfx/ipc/buffer_types/buffer_types/gfx_param_traits.orce/src/toolchain:target)(/build/source/src/toolchain:target))
../../3rdparty/chromium/ui/gfx/ipc/buffer_types/gfx_param_traits.cc: In static member function 'static void IPC::ParamTraits<gfx::BufferUsageAndFormat>::Log(const gfx::BufferUsageAndFormat&, std::string*)':
../../3rdparty/chromium/ui/gfx/ipc/buffer_types/gfx_param_traits.cc:33:35: warning: format '%d' expects argument of type 'int', but argument 2 has type 'const gfx::BufferUsage' [-Wformat=]
   33 |   l->append(base::StringPrintf("(%d, %d)", p.usage, p.format));
      |                                  ~^        ~~~~~~~
      |                                   |          |
      |                                   int        const gfx::BufferUsage
../../3rdparty/chromium/ui/gfx/ipc/buffer_types/gfx_param_traits.cc:33:39: warning: format '%d' expects argument of type 'int', but argument 3 has type 'const gfx::BufferFormat' [-Wformat=]
   33 |   l->append(base::StringPrintf("(%d, %d)", p.usage, p.format));
      |                                      ~^             ~~~~~~~~
      |                                       |               |
      |                                       int             const gfx::BufferFormat
[5537/24855] CXX host/obj/base/base/logging.o9.ombo_1.oes/origin.mojom-shared.ot):target)
../../3rdparty/chromium/base/logging.cc:11: warning: ignoring '#pragma clang max_tokens_here' [-Wunknown-pragmas]
   11 | #pragma clang max_tokens_here 350000
[5542/24855] CXX host/obj/base/base/base_jumbo_2.oK
In file included from host/gen/base/base_jumbo_2.cc:6:
./../../3rdparty/chromium/base/check.cc:11: warning: ignoring '#pragma clang max_tokens_here' [-Wunknown-pragmas]
   11 | #pragma clang max_tokens_here 17000
In file included from host/gen/base/base_jumbo_2.cc:7:
./../../3rdparty/chromium/base/check_op.cc:11: warning: ignoring '#pragma clang max_tokens_here' [-Wunknown-pragmas]
   11 | #pragma clang max_tokens_here 244000
[5543/24855] CXX host/obj/base/base/base_jumbo_13.o
In file included from host/gen/base/base_jumbo_13.cc:7:
./../../3rdparty/chromium/base/notreached.cc:11: warning: ignoring '#pragma clang max_tokens_here' [-Wunknown-pragmas]
   11 | #pragma clang max_tokens_here 17000
[5544/24855] CC host/obj/third_party/boringssl/boringssl/bcm.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5566/24855] CXX host/obj/base/base/base_jumbo_4.oK
In file included from host/gen/base/base_jumbo_4.cc:6:
./../../3rdparty/chromium/base/debug/alias.cc:11: warning: ignoring '#pragma clang max_tokens_here' [-Wunknown-pragmas]
   11 | #pragma clang max_tokens_here 250
[5576/24855] CC host/obj/base/base/base_jumbo_c.ome_track_event.stamp[Ktations.a
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5630/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/ring_buffer.ol_coef.ocriptor.oK:target)[KKamp[K
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5631/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/auto_corr_to_refl_coef.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5632/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/auto_correlation.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5633/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/copy_set_operations.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5635/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/cross_correlation.o[K
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5637/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/energy.oitrate_allocator.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5638/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/downsample_fast.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5639/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/division_operations.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5640/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/filter_ar.ouare.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5641/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/filter_ma_fast_q12.o.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5642/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/get_hanning_window.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5644/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/get_scaling_square.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5645/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/ilbc_specific_functions.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5648/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/randomization_functions.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5649/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/lpc_to_refl_coef.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5650/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/levinson_durbin.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5651/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/refl_coef_to_lpc.ol.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5652/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/min_max_operations.oK
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5653/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/real_fft.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5654/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/resample_48khz.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5655/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/spl_init.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5656/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/spl_inl.olter.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5657/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/resample_by_2.ox_squared.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5658/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/spl_sqrt.og_operations.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5659/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/resample_fractional.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5660/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/resample.ok.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5661/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/sqrt_of_one_minus_x_squared.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5662/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/vector_scaling_operations.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5663/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/vad_gmm.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5664/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/vad_sp.o.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5665/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/splitting_filter.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5666/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/vad_filterbank.oo
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5670/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/resample_by_2_internal.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5673/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/webrtc_vad.o256.a
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5679/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/filter_ar_fast_q12.o_correlation/auto_correlation.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5680/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/complex_bit_reverse.omon.a
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5689/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/complex_fft.oarget)K.inputdeps.stampeps.stamp
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5692/24855] CXX host/obj/base/base/base_jumbo_23.oeycode_converter.o
In file included from host/gen/base/base_jumbo_23.cc:9:
./../../3rdparty/chromium/base/task/sequence_manager/task_queue_impl.cc: In member function 'void base::sequence_manager::internal::TaskQueueImpl::MaybeReportIpcTaskQueuedFromAnyThreadUnlocked(base::sequence_manager::Task*, const char*)':
./../../3rdparty/chromium/base/task/sequence_manager/task_queue_impl.cc:1320:8: warning: variable 'should_report' set but not used [-Wunused-but-set-variable]
 1320 |   bool should_report = false;
      |        ^~~~~~~~~~~~~
[5693/24855] CC obj/third_party/webrtc/common_audio/common_audio_c/vad_core.ohain:target)
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5748/24855] CXX host/obj/base/base/base_jumbo_47.oo[K.oerter.oKle_level_id.oorrelation/auto_correlation.o
In file included from host/gen/base/base_jumbo_47.cc:9:
./../../3rdparty/chromium/base/trace_event/traced_value.cc: In constructor 'base::trace_event::TracedValue::ValueHolder::ValueHolder(base::trace_event::TracedValue::ValueHolder&&)':
./../../3rdparty/chromium/base/trace_event/traced_value.cc:726:7: warning: '*this.base::trace_event::TracedValue::ValueHolder::kept_value_type_' is used uninitialized [-Wuninitialized]
  726 |   if (kept_value_type_ == KeptValueType::kStdStringType) {
      |       ^~~~~~~~~~~~~~~~
[5757/24855] ACTION //ui/webui/resources/cr_components/customize_themes:web_components_local(/build/source/src/toolchain:target)[K
/build/source/src/3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5758/24855] ACTION //ui/webui/resources/cr_elements/cr_fingerprint:cr_fingerprint_icon_module(/build/source/src/toolchain:target)rget)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5759/24855] ACTION //ui/webui/resources/cr_elements/cr_input:cr_input_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5760/24855] ACTION //ui/webui/resources/cr_elements/cr_fingerprint:cr_fingerprint_progress_arc_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5761/24855] ACTION //ui/webui/resources/cr_elements/cr_profile_avatar_selector:cr_profile_avatar_selector_grid_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5762/24855] ACTION //ui/webui/resources/cr_elements/cr_input:cr_input_style_css_module(/build/source/src/toolchain:target)e/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5764/24855] ACTION //ui/webui/resources/cr_elements/cr_profile_avatar_selector:cr_profile_avatar_selector_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5765/24855] ACTION //ui/webui/resources/cr_elements/cr_radio_button:cr_radio_button_module(/build/source/src/toolchain:target)target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5766/24855] ACTION //ui/webui/resources/cr_elements/cr_radio_button:cr_radio_button_style_css_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5767/24855] ACTION //ui/webui/resources/cr_elements/cr_radio_button:modulize(/build/source/src/toolchain:target)ain:target)
/build/source/src/core/release/../../3rdparty/chromium/ui/webui/resources/tools/js_modulizer.py:46: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
/build/source/src/core/release/../../3rdparty/chromium/ui/webui/resources/tools/js_modulizer.py:52: SyntaxWarning: invalid escape sequence '\('
  CR_DEFINE_START_REGEX = 'cr.define\('
[5768/24855] ACTION //ui/webui/resources/cr_elements/cr_radio_button:cr_card_radio_button_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5769/24855] ACTION //ui/webui/resources/cr_elements/cr_search_field:cr_search_field_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5770/24855] ACTION //ui/webui/resources/cr_elements/cr_search_field:modulize(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/ui/webui/resources/tools/js_modulizer.py:46: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
/build/source/src/core/release/../../3rdparty/chromium/ui/webui/resources/tools/js_modulizer.py:52: SyntaxWarning: invalid escape sequence '\('
  CR_DEFINE_START_REGEX = 'cr.define\('
[5771/24855] ACTION //ui/webui/resources/cr_elements/cr_toast:cr_toast_manager_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5772/24855] ACTION //ui/webui/resources/cr_elements/cr_toast:cr_toast_module(/build/source/src/toolchain:target)lchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5773/24855] ACTION //ui/webui/resources/cr_elements/cr_toolbar:cr_toolbar_module(/build/source/src/toolchain:target)olchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5774/24855] ACTION //ui/webui/resources/cr_elements/cr_toolbar:cr_toolbar_search_field_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5775/24855] ACTION //ui/webui/resources/cr_elements/cr_toolbar:cr_toolbar_selection_overlay_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5777/24855] ACTION //ui/webui/resources/cr_elements/policy:cr_policy_indicator_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5778/24855] ACTION //ui/webui/resources/cr_elements/policy:cr_policy_pref_indicator_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5783/24855] ACTION //ui/webui/resources/cr_elements/policy:cr_tooltip_icon_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5785/24855] ACTION //ui/webui/resources/cr_elements/policy:modulize(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/ui/webui/resources/tools/js_modulizer.py:46: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
/build/source/src/core/release/../../3rdparty/chromium/ui/webui/resources/tools/js_modulizer.py:52: SyntaxWarning: invalid escape sequence '\('
  CR_DEFINE_START_REGEX = 'cr.define\('
[5786/24855] ACTION //ui/webui/resources/js/cr:modulize(/build/source/src/toolchain:target)K
/build/source/src/core/release/../../3rdparty/chromium/ui/webui/resources/tools/js_modulizer.py:46: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
/build/source/src/core/release/../../3rdparty/chromium/ui/webui/resources/tools/js_modulizer.py:52: SyntaxWarning: invalid escape sequence '\('
  CR_DEFINE_START_REGEX = 'cr.define\('
[5919/24855] CC obj/third_party/webrtc/modules/third_party/fft/fft/fft.oad/rnn_vad_pitch/pitch_search.o[K.stamps_internal.oolchain:target)Ket)[K
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[5929/24855] ACTION //ui/webui/resources/cr_elements:action_link_css_module(/build/source/src/toolchain:target)[Kn:target)et)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5930/24855] ACTION //ui/webui/resources/cr_elements:cr_icons_css_module(/build/source/src/toolchain:target)K
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5931/24855] ACTION //ui/webui/resources/cr_elements:cr_page_host_style_css_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5932/24855] ACTION //ui/webui/resources/cr_components/managed_footnote:managed_footnote_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5933/24855] ACTION //ui/webui/resources/cr_elements:hidden_style_css_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5934/24855] ACTION //ui/webui/resources/cr_elements:icons_module(/build/source/src/toolchain:target)target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5935/24855] ACTION //ui/webui/resources/cr_elements:md_select_css_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5936/24855] ACTION //ui/webui/resources/cr_elements:modulize(/build/source/src/toolchain:target)rce/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/ui/webui/resources/tools/js_modulizer.py:46: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
/build/source/src/core/release/../../3rdparty/chromium/ui/webui/resources/tools/js_modulizer.py:52: SyntaxWarning: invalid escape sequence '\('
  CR_DEFINE_START_REGEX = 'cr.define\('
[5937/24855] ACTION //ui/webui/resources/cr_elements:search_highlight_style_css_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5940/24855] ACTION //ui/webui/resources/cr_elements:shared_vars_css_module(/build/source/src/toolchain:target)))
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5941/24855] ACTION //ui/webui/resources/cr_elements:shared_style_css_module(/build/source/src/toolchain:target)lchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5946/24855] ACTION //ui/webui/resources/cr_elements/cr_action_menu:cr_action_menu_module(/build/source/src/toolchain:target)al.o
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5949/24855] ACTION //ui/webui/resources/cr_elements/cr_button:cr_button_module(/build/source/src/toolchain:target))et)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5950/24855] ACTION //ui/webui/resources/cr_elements/cr_checkbox:cr_checkbox_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5953/24855] ACTION //ui/webui/resources/cr_elements/cr_drawer:cr_drawer_module(/build/source/src/toolchain:target)mpmp
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5961/24855] ACTION //ui/webui/resources/cr_elements/cr_expand_button:cr_expand_button_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5963/24855] ACTION //ui/webui/resources/cr_elements/cr_dialog:cr_dialog_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5966/24855] ACTION //ui/webui/resources/cr_elements/cr_link_row:cr_link_row_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5967/24855] ACTION //ui/webui/resources/cr_elements/cr_icon_button:cr_icon_button_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5973/24855] ACTION //ui/webui/resources/cr_elements/cr_lazy_render:cr_lazy_render_module(/build/source/src/toolchain:target)[K
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5974/24855] ACTION //ui/webui/resources/cr_elements/cr_lottie:cr_lottie_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5979/24855] ACTION //ui/webui/resources/cr_elements/cr_radio_group:cr_radio_group_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5981/24855] ACTION //ui/webui/resources/cr_elements/cr_slider:cr_slider_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5982/24855] ACTION //ui/webui/resources/cr_elements/cr_tabs:cr_tabs_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5983/24855] ACTION //ui/webui/resources/cr_elements/cr_toggle:cr_toggle_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[5984/24855] ACTION //ui/webui/resources/cr_elements/cr_view_manager:cr_view_manager_module(/build/source/src/toolchain:target)
/build/source/src/core/release/../../3rdparty/chromium/tools/polymer/polymer.py:388: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
[6043/24855] CC obj/third_party/webrtc/modules/audio_coding/isac_vad/filter_functions.offt.oriptor.aKces/pinset.oamp[Kstate_entry.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[6047/24855] CC obj/third_party/webrtc/modules/audio_coding/isac_vad/isac_vad.ostatistics/audio_processing_statistics.oecurity_state_entry.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[6048/24855] CC obj/third_party/webrtc/modules/audio_coding/isac_vad/pitch_filter.o
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[6071/24855] CC obj/third_party/webrtc/modules/audio_coding/isac_vad/pitch_estimator.o[Kxperiment.o_sources/pinsets.o[K
cc1: warning: command-line option '-Wno-class-memaccess' is valid for C++/ObjC++ but not for C
[6150/24855] ACTION //ui/webui/resources/js:modulize(/build/source/src/toolchain:target)Kate_generator/transport_security_state_generator.o
/build/source/src/core/release/../../3rdparty/chromium/ui/webui/resources/tools/js_modulizer.py:46: SyntaxWarning: invalid escape sequence '\s'
  IGNORE_LINE_REGEX = '\s*/\* #ignore \*/(\S|\s)*'
/build/source/src/core/release/../../3rdparty/chromium/ui/webui/resources/tools/js_modulizer.py:52: SyntaxWarning: invalid escape sequence '\('
  CR_DEFINE_START_REGEX = 'cr.define\('
[6152/24855] CXX obj/third_party/webrtc/modules/audio_processing/agc2/rnn_vad/rnn_vad/rnn.ouild/source/src/toolchain:target)
In file included from ../../3rdparty/chromium/third_party/webrtc/modules/audio_processing/agc2/rnn_vad/rnn.h:21,
                 from ../../3rdparty/chromium/third_party/webrtc/modules/audio_processing/agc2/rnn_vad/rnn.cc:11:
../../3rdparty/chromium/third_party/webrtc/api/function_view.h: In instantiation of 'rtc::FunctionView<RetT(ArgT ...)>::FunctionView(F&&) [with F = float (&)(float); typename std::enable_if<std::is_function<typename std::remove_pointer<typename std::remove_reference<_Up>::type>::type>::value>::type* <anonymous> = 0; RetT = float; ArgT = {float}]':
../../3rdparty/chromium/third_party/webrtc/modules/audio_processing/agc2/rnn_vad/rnn.cc:379:7:   required from here
  379 |     : input_layer_(kInputLayerInputSize,
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  380 |                    kInputLayerOutputSize,
      |                    ~~~~~~~~~~~~~~~~~~~~~~
  381 |                    kInputDenseBias,
      |                    ~~~~~~~~~~~~~~~~
  382 |                    kInputDenseWeights,
      |                    ~~~~~~~~~~~~~~~~~~~
  383 |                    TansigApproximated,
      |                    ~~~~~~~~~~~~~~~~~~~
  384 |                    DetectOptimization()),
      |                    ~~~~~~~~~~~~~~~~~~~~~
../../3rdparty/chromium/third_party/webrtc/api/function_view.h:79:17: warning: the compiler can assume that the address of 'f' will never be NULL [-Waddress]
   79 |       : call_(f ? CallFunPtr<typename std::remove_pointer<F>::type> : nullptr) {
      |               ~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../../3rdparty/chromium/third_party/webrtc/api/function_view.h:78:20: note: 'f' declared here
   78 |   FunctionView(F&& f)
      |                ~~~~^
[6192/24855] CXX obj/ui/gfx/gfx/gfx_jumbo_2.oetrics_proto/user_action_event.pb.osion.pb.o[Krator/transport_security_state_generator.oet)
In file included from gen/ui/gfx/gfx_jumbo_2.cc:13:
./../../3rdparty/chromium/ui/gfx/image/image_util.cc: In function 'bool gfx::JPEG1xEncodedDataFromSkiaRepresentation(const Image&, int, std::vector<unsigned char>*)':
./../../3rdparty/chromium/ui/gfx/image/image_util.cc:66:28: warning: possibly dangling reference to a temporary [-Wdangling-reference]
   66 |   const gfx::ImageSkiaRep& image_skia_rep =
      |                            ^~~~~~~~~~~~~~
./../../3rdparty/chromium/ui/gfx/image/image_util.cc:67:44: note: the temporary was destroyed at the end of the full expression 'gfx::Image::AsImageSkia() const().gfx::ImageSkia::GetRepresentation(1.0e+0f)'
   67 |       image.AsImageSkia().GetRepresentation(1.0f);
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
./../../3rdparty/chromium/ui/gfx/image/image_util.cc: In function 'gfx::Image gfx::ResizedImageForSearchByImageSkiaRepresentation(const Image&)':
./../../3rdparty/chromium/ui/gfx/image/image_util.cc:79:28: warning: possibly dangling reference to a temporary [-Wdangling-reference]
   79 |   const gfx::ImageSkiaRep& image_skia_rep =
      |                            ^~~~~~~~~~~~~~
./../../3rdparty/chromium/ui/gfx/image/image_util.cc:80:44: note: the temporary was destroyed at the end of the full expression 'gfx::Image::AsImageSkia() const().gfx::ImageSkia::GetRepresentation(1.0e+0f)'
   80 |       image.AsImageSkia().GetRepresentation(1.0f);
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
[6346/24855] CXX obj/ui/display/display/display_jumbo_2.osing/agc2/adaptive_digital/saturation_protector.oator.oKrget)
In file included from ../../3rdparty/chromium/base/check_op.h:11,
                 from ../../3rdparty/chromium/base/observer_list.h:16,
                 from ../../3rdparty/chromium/ui/display/display_list.h:13,
                 from ./../../3rdparty/chromium/ui/display/display_list.cc:5,
                 from gen/ui/display/display_jumbo_2.cc:5:
./../../3rdparty/chromium/ui/display/screen.cc: In member function 'void display::Screen::SetScopedDisplayForNewWindows(int64_t)':
./../../3rdparty/chromium/ui/display/screen.cc:108:21: warning: suggest parentheses around comparison in operand of '^' [-Wparentheses]
  108 |   DCHECK(display_id == kInvalidDisplayId ^
      |          ~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
../../3rdparty/chromium/base/check.h:61:35: note: in definition of macro 'EAT_CHECK_STREAM_PARAMS'
   61 |        : ::logging::VoidifyStream(expr) & (*::logging::g_swallow_stream)
      |                                   ^~~~
./../../3rdparty/chromium/ui/display/screen.cc:108:3: note: in expansion of macro 'DCHECK'
  108 |   DCHECK(display_id == kInvalidDisplayId ^
      |   ^~~~~~
[6426/24855] CXX obj/net/dns/dns/host_resolver.ostener_impl.oKfile.pb.os.mojom-shared.oevel_estimator.oet)
../../3rdparty/chromium/net/dns/host_resolver.cc: In member function 'virtual const base::Optional<std::vector<bool> >& net::HostResolver::ResolveHostRequest::GetIntegrityResultsForTesting() const':
../../3rdparty/chromium/net/dns/host_resolver.cc:82:16: warning: returning reference to temporary [-Wreturn-local-addr]
   82 |   return base::Optional<std::vector<bool>>();
      |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[6466/24855] CXX obj/third_party/crashpad/crashpad/util/util/pdb_structures.oe_dcheck.ops.stamp
In file included from ../../3rdparty/chromium/third_party/crashpad/crashpad/util/misc/pdb_structures.cc:15:
../../3rdparty/chromium/third_party/crashpad/crashpad/util/misc/pdb_structures.h:44:38: warning: multi-character character constant [-Wmultichar]
   44 |   static const uint32_t kSignature = '01BN';
      |                                      ^~~~~~
../../3rdparty/chromium/third_party/crashpad/crashpad/util/misc/pdb_structures.h:100:38: warning: multi-character character constant [-Wmultichar]
  100 |   static const uint32_t kSignature = 'SDSR';
      |                                      ^~~~~~
../../3rdparty/chromium/third_party/crashpad/crashpad/util/misc/pdb_structures.h:134:38: warning: multi-character character constant [-Wmultichar]
  134 |   static const uint32_t kSignature = 'BpEL';
      |                                      ^~~~~~
[6574/24855] CXX obj/third_party/crashpad/crashpad/util/util/http_transport_socket.oppressor_impl/wpd_tree.opressor_impl.on.jss/mobile_throttling.jsel.js
../../3rdparty/chromium/third_party/crashpad/crashpad/util/net/http_transport_socket.cc: In function 'bool crashpad::{anonymous}::WriteRequest(Stream*, const std::string&, const std::string&, const crashpad::HTTPHeaders&, crashpad::HTTPBodyStream*)':
../../3rdparty/chromium/third_party/crashpad/crashpad/util/net/http_transport_socket.cc:404:14: warning: 'char* __builtin_strncpy(char*, const char*, long unsigned int)' output may be truncated copying 8 bytes from a string of length 8 [-Wstringop-truncation]
  404 |       strncpy(buf.size, tmp, sizeof(buf.size));
      |              ^
[6680/24855] CXX obj/ui/events/ozone/layout/layout/xkb_keyboard_layout_engine.oshared.ooKs.o.oon.oessor_impl.o
../../3rdparty/chromium/ui/events/ozone/layout/xkb/xkb_keyboard_layout_engine.cc: In member function 'virtual void ui::XkbKeyboardLayoutEngine::SetKeymap(xkb_keymap*)':
../../3rdparty/chromium/ui/events/ozone/layout/xkb/xkb_keyboard_layout_engine.cc:842:18: warning: variable 'num_lock_mask' set but not used [-Wunused-but-set-variable]
  842 |   xkb_mod_mask_t num_lock_mask = 0;
      |                  ^~~~~~~~~~~~~
[6744/24855] CXX obj/ui/latency/latency/latency_jumbo_1.on.oer.o[KKener.os_mojom_traits.ot)olchain:target)
In file included from gen/ui/latency/latency_jumbo_1.cc:5:
./../../3rdparty/chromium/ui/latency/latency_info.cc:79:1: warning: 'static std::unique_ptr<base::trace_event::ConvertableToTraceFormat> {anonymous}::LatencyInfoTracedValue::FromValue(std::unique_ptr<base::Value>)' defined but not used [-Wunused-function]
   79 | LatencyInfoTracedValue::FromValue(std::unique_ptr<base::Value> value) {
      | ^~~~~~~~~~~~~~~~~~~~~~
[6926/24855] CXX obj/net/third_party/quiche/quiche/quic_framer.ongerprint_proof_verifier.oo
../../3rdparty/chromium/net/third_party/quiche/src/quic/core/quic_framer.cc: In member function 'bool quic::QuicFramer::AppendIetfAckFrameAndTypeByte(const quic::QuicAckFrame&, quic::QuicDataWriter*)':
../../3rdparty/chromium/net/third_party/quiche/src/quic/core/quic_framer.cc:5559:61: warning: comparison of integer expressions of different signedness: 'size_t' {aka 'long unsigned int'} and 'int' [-Wsign-compare]
 5559 |         static_cast<size_t>(writer->remaining() - ecn_size) <
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
 5560 |             QuicDataWriter::GetVarInt62Len(gap) +
      |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~            
 5561 |                 QuicDataWriter::GetVarInt62Len(ack_range)) {
      |                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~    
[6972/24855] CXX obj/services/service_manager/public/mojom/mojom_shared_cpp_sources/interface_provider_spec.mojom-shared.oK
In file included from gen/services/service_manager/public/mojom/interface_provider_spec.mojom-shared.h:26,
                 from gen/services/service_manager/public/mojom/interface_provider_spec.mojom-shared.cc:7:
gen/services/service_manager/public/mojom/interface_provider_spec.mojom-shared-internal.h:206:162: warning: identifier 'requires' is a keyword in C++20 [-Wc++20-compat]
  206 |   mojo::internal::Pointer<mojo::internal::Map_Data<mojo::internal::Pointer<mojo::internal::String_Data>, mojo::internal::Pointer<internal::CapabilitySet_Data>>> requires;
      |                                                                                                                                                                  ^~~~~~~~
[6991/24855] CXX obj/services/service_manager/public/mojom/mojom_shared_cpp_sources/service.mojom-shared.oed.oo
In file included from gen/services/service_manager/public/mojom/service.mojom-shared-internal.h:17,
                 from gen/services/service_manager/public/mojom/service.mojom-shared.h:26,
                 from gen/services/service_manager/public/mojom/service.mojom-shared.cc:7:
gen/services/service_manager/public/mojom/interface_provider_spec.mojom-shared-internal.h:206:162: warning: identifier 'requires' is a keyword in C++20 [-Wc++20-compat]
  206 |   mojo::internal::Pointer<mojo::internal::Map_Data<mojo::internal::Pointer<mojo::internal::String_Data>, mojo::internal::Pointer<internal::CapabilitySet_Data>>> requires;
      |                                                                                                                                                                  ^~~~~~~~
[7030/24855] CXX obj/third_party/crashpad/crashpad/client/client/annotation_list.on.oter_erl.oom-shared.o_submodule_creators.oarget)
In file included from ../../3rdparty/chromium/third_party/crashpad/crashpad/client/annotation_list.cc:18:
../../3rdparty/chromium/third_party/crashpad/crashpad/client/crashpad_info.h:223:18: warning: multi-character character constant [-Wmultichar]
  223 |     kSignature = 'CPad',
      |                  ^~~~~~
[7031/24855] CXX obj/third_party/crashpad/crashpad/client/client/crashpad_info.o.o
In file included from ../../3rdparty/chromium/third_party/crashpad/crashpad/client/crashpad_info.cc:15:
../../3rdparty/chromium/third_party/crashpad/crashpad/client/crashpad_info.h:223:18: warning: multi-character character constant [-Wmultichar]
  223 |     kSignature = 'CPad',
      |                  ^~~~~~
[7035/24855] CXX obj/third_party/crashpad/crashpad/client/client/settings.ock_buffer.oetrics.otionally_built_submodule_creators.o
../../3rdparty/chromium/third_party/crashpad/crashpad/client/settings.cc:88:46: warning: multi-character character constant [-Wmultichar]
   88 |   static constexpr uint32_t kSettingsMagic = 'CPds';
      |                                              ^~~~~~
[7047/24855] CXX obj/third_party/crashpad/crashpad/client/client/crashpad_client_linux.ooe.ooo
../../3rdparty/chromium/third_party/crashpad/crashpad/client/crashpad_client_linux.cc: In lambda function:
../../3rdparty/chromium/third_party/crashpad/crashpad/client/crashpad_client_linux.cc:459:31: warning: passing argument 2 to 'restrict'-qualified parameter aliases with argument 1 [-Wrestrict]
  459 |       if (sigaltstack(&stack, &stack) != 0) {
      |                       ~~~~~~  ^~~~~~
[7109/24855] CXX obj/third_party/webrtc/modules/audio_processing/agc/legacy_agc/digital_agc.otor.oestimator.o
../../3rdparty/chromium/third_party/webrtc/modules/audio_processing/agc/legacy/digital_agc.cc: In function 'int32_t webrtc::WebRtcAgc_ComputeDigitalGains(DigitalAgc*, const int16_t* const*, size_t, uint32_t, int16_t, int32_t*)':
../../3rdparty/chromium/third_party/webrtc/modules/audio_processing/agc/legacy/digital_agc.cc:297:11: warning: variable 'L2' set but not used [-Wunused-but-set-variable]
  297 |   int16_t L2;  // samples/subframe
      |           ^~
[7432/24855] CXX obj/net/net/http_auth_cache.o.o[K[Ko.oram.oKjom.oKKe_to_file_task.oKrget):target)
../../3rdparty/chromium/net/http/http_auth_cache.cc: In member function 'net::HttpAuthCache::Entry* net::HttpAuthCache::Add(const GURL&, net::HttpAuth::Target, const std::string&, net::HttpAuth::Scheme, const net::NetworkIsolationKey&, const std::string&, const net::AuthCredentials&, const std::string&)':
../../3rdparty/chromium/net/http/http_auth_cache.cc:169:10: warning: variable 'evicted' set but not used [-Wunused-but-set-variable]
  169 |     bool evicted = false;
      |          ^~~~~~~
../../3rdparty/chromium/net/http/http_auth_cache.cc: In member function 'void net::HttpAuthCache::Entry::AddPath(const std::string&)':
../../3rdparty/chromium/net/http/http_auth_cache.cc:247:10: warning: variable 'evicted' set but not used [-Wunused-but-set-variable]
  247 |     bool evicted = false;
      |          ^~~~~~~
[7559/24855] CXX obj/net/net/udp_socket_global_limits.ol.o.o
In member function 'void net::OwnedUDPSocketCount::Reset()',
    inlined from 'net::OwnedUDPSocketCount& net::OwnedUDPSocketCount::operator=(net::OwnedUDPSocketCount&&)' at ../../3rdparty/chromium/net/socket/udp_socket_global_limits.cc:63:8,
    inlined from 'net::OwnedUDPSocketCount::OwnedUDPSocketCount(net::OwnedUDPSocketCount&&)' at ../../3rdparty/chromium/net/socket/udp_socket_global_limits.cc:58:26:
../../3rdparty/chromium/net/socket/udp_socket_global_limits.cc:74:8: warning: '*this.net::OwnedUDPSocketCount::empty_' is used uninitialized [-Wuninitialized]
   74 |   if (!empty_) {
      |        ^~~~~~
[7625/24855] CXX obj/net/net/address_tracker_linux.o[K[KKl.o

# goes on
```
### Additional context

The build doesn't terminate. Instead it gives endless log output for around an hour, and goes on until my pc goes out of memory (32Gb Ram).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.11 (Xantusia), 25.11.20251130.8bb5646`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/dgp9wmspgm6zhl66f0c81rvg3v7wwbsb-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467516
