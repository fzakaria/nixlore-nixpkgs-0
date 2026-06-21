From: "JaccoVE" <JaccoVE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Shotcut: Fails to launch
Date: Sun, 21 Jun 2026 16:31:00 +0000
Message-ID: <533958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533958
X-GitHub-Login: JaccoVE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Shotcut fails to start and crashes with the following message:

           PID: 50625 (.shotcut-wrappe)
           UID: 1000 (jacco)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Sun 2026-06-21 18:20:24 CEST (5s ago)
  Command Line: /run/current-system/sw/bin/shotcut
    Executable: /nix/store/ybdpsm10pv9vagxp0gxk9q18i5kpryss-shotcut-26.2.26/bin/.shotcut-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.shotcut.Shotcut@ed381c711b4943d9bc32d40d8fb7d34d.service
          Unit: user@1000.service
     User Unit: app-org.shotcut.Shotcut@ed381c711b4943d9bc32d40d8fb7d34d.service
         Slice: user-1000.slice
     Owner UID: 1000 (jacco)
       Boot ID: b4d7da0f98cf4eb3a2333e820bbc1ba5
    Machine ID: c029ab4cee7941f1b840b156f7fcf87a
      Hostname: nixos-knmi
       Storage: /var/lib/systemd/coredump/core.\x2eshotcut-wrappe.1000.b4d7da0f98cf4eb3a2333e820bbc1ba5.50625.1782058824000000.zst (present)
  Size on Disk: 6.6M
       Message: Process 50625 (.shotcut-wrappe) of user 1000 dumped core.
                
                Module /nix/store/ybdpsm10pv9vagxp0gxk9q18i5kpryss-shotcut-26.2.26/bin/.shotcut-wrapped without build-id.
                Module libglog.so.2 without build-id.
                Module libopencv_phase_unwrapping.so.413 without build-id.
                Module libopencv_plot.so.413 without build-id.
                Module libopencv_wechat_qrcode.so.413 without build-id.
                Module libopencv_superres.so.413 without build-id.
                Module libopencv_structured_light.so.413 without build-id.
                Module libopencv_stereo.so.413 wmessagesithout build-id.
                Module libopencv_signal.so.413 without build-id.
                Module libopencv_sfm.so.413 without build-id.
                Module libopencv_saliency.so.413 without build-id.
                Module libopencv_reg.so.413 without build-id.
                Module libopencv_rapid.so.413 without build-id.
                Module libopencv_quality.so.413 without build-id.
                Module libopencv_intensity_transform.so.413 without build-id.
                Module libopencv_img_hash.so.413 without build-id.
                Module libopencv_hfs.so.413 without build-id.
                Module libopencv_fuzzy.so.413 without build-id.
                Module libopencv_dnn_superres.so.413 without build-id.
                Module libopencv_dnn_objdetect.so.413 without build-id.
                Module libopencv_bioinspired.so.413 without build-id.
                Module facedetect.so without build-id.
                Module libatomic.so.1 without build-id.
                Module libv4lconvert.so.0 without build-id.
                Module libzimg.so.2 without build-id.
                Module libvidstab.so.1.2 without build-id.
                Module libass.so.9 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libcjson.so.1 without build-id.
                Module libmbedcrypto.so.16 without build-id.
                Module libnettle.so.8 without build-id.
                Module libhogweed.so.6 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libp11-kit.so.0 without build-id.
                Module libnuma.so.1 without build-id.
                Module libvmaf.so.3 without build-id.
                Module libsoxr.so.0 without build-id.
                Module libgfortran.so.5 without build-id.
                Module libabsl_log_severity.so.2601.0.0 without build-id.
                Module libabsl_raw_logging_internal.so.2601.0.0 without build-id.
                Module libabsl_throw_delegate.so.2601.0.0 without build-id.
                Module libabsl_spinlock_wait.so.2601.0.0 without build-id.
                Module libabsl_base.so.2601.0.0 without build-id.
                Module libabsl_strings_internal.so.2601.0.0 without build-id.
                Module libabsl_int128.so.2601.0.0 without build-id.
                Module libabsl_strings.so.2601.0.0 without build-id.
                Module libabsl_str_format_internal.so.2601.0.0 without build-id.
                Module libabsl_utf8_for_code_point.so.2601.0.0 without build-id.
                Module libabsl_decode_rust_punycode.so.2601.0.0 without build-id.
                Module libabsl_demangle_rust.so.2601.0.0 without build-id.
                Module libabsl_demangle_internal.so.2601.0.0 without build-id.
                Module libabsl_malloc_internal.so.2601.0.0 without build-id.
                Module libabsl_debugging_internal.so.2601.0.0 without build-id.
                Module libabsl_symbolize.so.2601.0.0 without build-id.
                Module libabsl_strerror.so.2601.0.0 without build-id.
                Module libabsl_leak_check.so.2601.0.0 without build-id.
                Module libabsl_city.so.2601.0.0 without build-id.
                Module libabsl_borrowed_fixup_buffer.so.2601.0.0 without build-id.
                Module libabsl_stacktrace.so.2601.0.0 without build-id.
                Module libabsl_crc_cpu_detect.so.2601.0.0 without build-id.
                Module libabsl_crc_internal.so.2601.0.0 without build-id.
                Module libabsl_crc32c.so.2601.0.0 without build-id.
                Module libabsl_crc_cord_state.so.2601.0.0 without build-id.
                Module libabsl_tracing_internal.so.2601.0.0 without build-id.
                Module libabsl_time_zone.so.2601.0.0 without build-id.
                Module libabsl_civil_time.so.2601.0.0 without build-id.
                Module libabsl_time.so.2601.0.0 without build-id.
                Module libabsl_kernel_timeout_internal.so.2601.0.0 without build-id.
                Module libabsl_graphcycles_internal.so.2601.0.0 without build-id.
                Module libabsl_synchronization.so.2601.0.0 without build-id.
                Module libabsl_cordz_handle.so.2601.0.0 without build-id.
                Module libabsl_exponential_biased.so.2601.0.0 without build-id.
                Module libabsl_cordz_functions.so.2601.0.0 without build-id.
                Module libabsl_cord_internal.so.2601.0.0 without build-id.
                Module libabsl_cordz_info.so.2601.0.0 without build-id.
                Module libabsl_cord.so.2601.0.0 without build-id.
                Module libabsl_status.so.2601.0.0 without build-id.
                Module libabsl_random_seed_gen_exception.so.2601.0.0 without build-id.
                Module libabsl_random_internal_seed_material.so.2601.0.0 without build-id.
                Module libabsl_random_internal_platform.so.2601.0.0 without build-id.
                Module libabsl_random_internal_randen_slow.so.2601.0.0 without build-id.
                Module libabsl_random_internal_randen_hwaes_impl.so.2601.0.0 without build-id.
                Module libabsl_random_internal_randen_hwaes.so.2601.0.0 without build-id.
                Module libabsl_random_internal_randen.so.2601.0.0 without build-id.
                Module libabsl_random_internal_entropy_pool.so.2601.0.0 without build-id.
                Module libabsl_random_seed_sequences.so.2601.0.0 without build-id.
                Module libabsl_random_distributions.so.2601.0.0 without build-id.
                Module libabsl_hashtablez_sampler.so.2601.0.0 without build-id.
                Module libabsl_raw_hash_set.so.2601.0.0 without build-id.
                Module libabsl_log_internal_globals.so.2601.0.0 without build-id.
                Module libabsl_log_internal_fnmatch.so.2601.0.0 without build-id.
                Module libabsl_vlog_config_internal.so.2601.0.0 without build-id.
                Module libabsl_log_globals.so.2601.0.0 without build-id.
                Module libabsl_flags_commandlineflag_internal.so.2601.0.0 without build-id.
                Module libabsl_flags_commandlineflag.so.2601.0.0 without build-id.
                Module libabsl_flags_private_handle_accessor.so.2601.0.0 without build-id.
                Module libabsl_flags_program_name.so.2601.0.0 without build-id.
                Module libabsl_flags_config.so.2601.0.0 without build-id.
                Module libabsl_flags_reflection.so.2601.0.0 without build-id.
                Module libabsl_flags_marshalling.so.2601.0.0 without build-id.
                Module libabsl_flags_internal.so.2601.0.0 without build-id.
                Module libabsl_log_internal_proto.so.2601.0.0 without build-id.
                Module libabsl_log_entry.so.2601.0.0 without build-id.
                Module libabsl_log_sink.so.2601.0.0 without build-id.
                Module libabsl_log_internal_log_sink_set.so.2601.0.0 without build-id.
                Module libabsl_log_internal_structured_proto.so.2601.0.0 without build-id.
                Module libabsl_log_internal_format.so.2601.0.0 without build-id.
                Module libabsl_examine_stack.so.2601.0.0 without build-id.
                Module libabsl_log_internal_nullguard.so.2601.0.0 without build-id.
                Module libabsl_log_internal_conditions.so.2601.0.0 without build-id.
                Module libabsl_log_internal_check_op.so.2601.0.0 without build-id.
                Module libabsl_statusor.so.2601.0.0 without build-id.
                Module libabsl_log_initialize.so.2601.0.0 without build-id.
                Module libabsl_die_if_null.so.2601.0.0 without build-id.
                Module libImath-3_2.so.30 without build-id.
                Module libIex-3_4.so.33 without build-id.
                Module libOpenEXRCore-3_4.so.33 without build-id.
                Module libIlmThread-3_4.so.33 without build-id.
                Module libLerc.so.4 without build-id.
                Module libdeflate.so.0 without build-id.
                Module libsharpyuv.so.0 without build-id.
                Module libv4l2.so.0 without build-id.
                Module libasound.so.2 without build-id.
                Module libavfilter.so.11 without build-id.
                Module libvdpau.so.1 without build-id.
                Module libva-drm.so.2 without build-id.
                Module libssh.so.4 without build-id.
                Module libsrt.so.1.5 without build-id.
                Module librist.so.4 without build-id.
                Module libgnutls.so.30 without build-id.
                Module libgmp.so.10 without build-id.
                Module libbluray.so.3 without build-id.
                Module libopenmpt.so.0 without build-id.
                Module libva.so.2 without build-id.
                Module libxvidcore.so.4 without build-id.
                Module libx265.so.215 without build-id.
                Module libx264.so.164 without build-id.
                Module libtheoradec.so.2 without build-id.
                Module libtheoraenc.so.2 without build-id.
                Module libSvtAv1Enc.so.3 without build-id.
                Module libspeex.so.1 without build-id.
                Module liboapv.so.2 without build-id.
                Module libaom.so.3 without build-id.
                Module libzvbi.so.0 without build-id.
                Module libdav1d.so.7 without build-id.
                Module libvpx.so.12 without build-id.
                Module libswresample.so.6 without build-id.
                Module libgflags.so.2.2 without build-id.
                Module libaec.so.0 without build-id.
                Module libsz.so.2 without build-id.
                Module liborc-0.4.so.0 without build-id.
                Module libunwind.so.8 without build-id.
                Module libopenblas.so.0 without build-id.
                Module libOpenCL.so.1 without build-id.
                Module libabsl_hash.so.2601.0.0 without build-id.
                Module libabsl_log_internal_message.so.2601.0.0 without build-id.
                Module libOpenEXR-3_4.so.33 without build-id.
                Module libopenjp2.so.7 without build-id.
                Module libtiff.so.6 without build-id.
                Module libwebpdemux.so.2 without build-id.
                Module libwebpmux.so.3 without build-id.
                Module libwebp.so.7 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libavdevice.so.62 without build-id.
                Module libswscale.so.9 without build-id.
                Module libavutil.so.60 without build-id.
                Module libavformat.so.62 without build-id.
                Module libavcodec.so.62 without build-id.
                Module libhdf5.so.310 without build-id.
                Module libopencv_core.so.413 without build-id.
                Module libopencv_imgproc.so.413 without build-id.
                Module libopencv_photo.so.413 without build-id.
                Module libopencv_flann.so.413 without build-id.
                Module libopencv_features2d.so.413 without build-id.
                Module libopencv_dnn.so.413 without build-id.
                Module libopencv_calib3d.so.413 without build-id.
                Module libopencv_objdetect.so.413 without build-id.
                Module libopencv_imgcodecs.so.413 without build-id.
                Module libopencv_videoio.so.413 without build-id.
                Module libopencv_video.so.413 without build-id.
                Module libopencv_ximgproc.so.413 without build-id.
                Module libopencv_optflow.so.413 without build-id.
                Module libopencv_ml.so.413 without build-id.
                Module libopencv_text.so.413 without build-id.
                Module libopencv_datasets.so.413 without build-id.
                Module libopencv_highgui.so.413 without build-id.
                Module libopencv_shape.so.413 without build-id.
                Module libopencv_xphoto.so.413 without build-id.
                Module libopencv_xobjdetect.so.413 without build-id.
                Module libopencv_xfeatures2d.so.413 without build-id.
                Module libopencv_videostab.so.413 without build-id.
                Module libopencv_tracking.so.413 without build-id.
                Module libopencv_surface_matching.so.413 without build-id.
                Module libopencv_rgbd.so.413 without build-id.
                Module libopencv_mcc.so.413 without build-id.
                Module libopencv_line_descriptor.so.413 without build-id.
                Module libopencv_hdf.so.413 without build-id.
                Module libopencv_face.so.413 without build-id.
                Module libopencv_dpm.so.413 without build-id.
                Module libopencv_ccalib.so.413 without build-id.
                Module libopencv_bgsegm.so.413 without build-id.
                Module libopencv_aruco.so.413 without build-id.
                Module libopencv_alphamat.so.413 without build-id.
                Module libopencv_stitching.so.413 without build-id.
                Module libopencv_gapi.so.413 without build-id.
                Module libmltfrei0r.so without build-id.
                Module libepoxy.so.0 without build-id.
                Module libmovit.so.8 without build-id.
                Module libmltmovit.so without build-id.
                Module libmltxine.so without build-id.
                Module libpciaccess.so.0 without build-id.
                Module libxml2.so.16 without build-id.
                Module libdrm_intel.so.1 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libsensors.so.5 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libnvidia-egl-xlib.so.1 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libnvidia-egl-xcb.so.1 without build-id.
                Module libnvidia-egl-gbm.so.1 without build-id.
                Module libnvidia-egl-wayland.so.1 without build-id.
                Module libgbm.so.1 without build-id.
                Module libdrm.so.2 without build-id.
                Module libnvidia-egl-wayland2.so.1 without build-id.
                Module liblzma.so.5 without build-id.
                Module libimobiledevice-glue-1.0.so.0 without build-id.
                Module libusbmuxd-2.0.so.7 without build-id.
                Module libltdl.so.7 without build-id.
                Module libvorbisfile.so.3 without build-id.
                Module libplist-2.0.so.4 without build-id.
                Module libimobiledevice-1.0.so.6 without build-id.
                Module libcanberra.so.0 without build-id.
                Module libXrender.so.1 without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libxcb-res.so.0 without build-id.
                Module libattr.so.1 without build-id.
                Module libacl.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libunistring.so.5 without build-id.
                Module libselinux.so.1 without build-id.
                Module libpsl.so.5 without build-id.
                Module libssh2.so.1 without build-id.
                Module libidn2.so.0 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libngtcp2.so.16 without build-id.
                Module libngtcp2_crypto_ossl.so.0 without build-id.
                Module libnghttp3.so.9 without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libogg.so.0 without build-id.
                Module libopus.so.0 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libFLAC.so.14 without build-id.
                Module libduktape.so.207 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libgomp.so.1 without build-id.
                Module libffi.so.8 without build-id.
                Module libpxbackend-1.0.so without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module libpcre2-16.so.0 without build-id.
                Module libb2.so.1 without build-id.
                Module libdouble-conversion.so.3 without build-id.
                Module libicudata.so.76 without build-id.
                Module libicuuc.so.76 without build-id.
                Module libicui18n.so.76 without build-id.
                Module libproxy.so.1 without build-id.
                Module libzstd.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libXext.so.6 without build-id.
                Module libz.so.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libmd4c.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpng16.so.16 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libEGL.so.1 without build-id.
                Module libvulkan.so without build-id.
                Module libxcb.so.1 without build-id.
                Module libpulse.so.0 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libOpenGL.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Module libfftw3.so.3 without build-id.
                Module libmlt-7.so.7 without build-id.
                Module libmlt++-7.so.7 without build-id.
                Module libX11.so.6 without build-id.
                Module libCuteLogger.so without build-id.
                Stack trace of thread 50625:
                #0  0x000074b1ec582bab __strcmp_avx2 (libc.so.6 + 0x182bab)
                #1  0x000074b1b2955397 _ZN6google12_GLOBAL__N_1L23RegisterCommandLineFlagEPKcS2_S2_PNS0_9FlagValueES4_.constprop.0 (libgflags.so.2.2 + 0xb397)
                #2  0x000074b1a7b8b097 _GLOBAL__sub_I_flags.cc (libglog.so.2 + 0x13097)
                #3  0x000074b1f0aae4bf call_init (ld-linux-x86-64.so.2 + 0x64bf)
                #4  0x000074b1f0aae59d _dl_init (ld-linux-x86-64.so.2 + 0x659d)
                #5  0x000074b1f0aaa52d _dl_catch_exception (ld-linux-x86-64.so.2 + 0x252d)
                #6  0x000074b1f0ab5979 dl_open_worker (ld-linux-x86-64.so.2 + 0xd979)
                #7  0x000074b1f0aaa486 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x2486)
                #8  0x000074b1f0ab5dba _dl_open (ld-linux-x86-64.so.2 + 0xddba)
                #9  0x000074b1ec499b24 dlopen_doit (libc.so.6 + 0x99b24)
                #10 0x000074b1f0aaa486 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x2486)
                #11 0x000074b1f0aaa5d9 _dl_catch_error (ld-linux-x86-64.so.2 + 0x25d9)
                #12 0x000074b1ec499593 _dlerror_run (libc.so.6 + 0x99593)
                #13 0x000074b1ec499beb dlopen@GLIBC_2.2.5 (libc.so.6 + 0x99beb)
                #14 0x000074b1d7ff9fb3 mlt_register (libmltfrei0r.so + 0x4fb3)
                #15 0x000074b1f04f82bb mlt_repository_init (libmlt-7.so.7 + 0x3d2bb)
                #16 0x000074b1f04d5d9b mlt_factory_init (libmlt-7.so.7 + 0x1ad9b)
                #17 0x000074b1f0525b0f _ZN3Mlt7Factory4initEPKc (libmlt++-7.so.7 + 0x1ab0f)
                #18 0x00005fa128b8a3c8 _ZN3Mlt10ControllerC1Ev (/nix/store/ybdpsm10pv9vagxp0gxk9q18i5kpryss-shotcut-26.2.26/bin/.shotcut-wrapped + 0x3423c8)
                #19 0x00005fa128c9ad1d _ZN3Mlt11VideoWidgetC1EP7QObject (/nix/store/ybdpsm10pv9vagxp0gxk9q18i5kpryss-shotcut-26.2.26/bin/.shotcut-wrapped + 0x452d1d)
                #20 0x00005fa128d4705f _ZN17OpenGLVideoWidgetC2EP7QObject (/nix/store/ybdpsm10pv9vagxp0gxk9q18i5kpryss-shotcut-26.2.26/bin/.shotcut-wrapped + 0x4ff05f)
                #21 0x00005fa128b876cd _ZN3Mlt10Controller9singletonEP7QObject (/nix/store/ybdpsm10pv9vagxp0gxk9q18i5kpryss-shotcut-26.2.26/bin/.shotcut-wrapped + 0x33f6cd)
                #22 0x00005fa128c24b47 _ZN6PlayerC2EP7QWidget (/nix/store/ybdpsm10pv9vagxp0gxk9q18i5kpryss-shotcut-26.2.26/bin/.shotcut-wrapped + 0x3dcb47)
                #23 0x00005fa128b40288 _ZN10MainWindow27setupAndConnectPlayerWidgetEv (/nix/store/ybdpsm10pv9vagxp0gxk9q18i5kpryss-shotcut-26.2.26/bin/.shotcut-wrapped + 0x2f8288)
                #24 0x00005fa128b745f8 _ZN10MainWindowC1Ev (/nix/store/ybdpsm10pv9vagxp0gxk9q18i5kpryss-shotcut-26.2.26/bin/.shotcut-wrapped + 0x32c5f8)
                #25 0x00005fa128b74e25 _ZN10MainWindow9singletonEv (/nix/store/ybdpsm10pv9vagxp0gxk9q18i5kpryss-shotcut-26.2.26/bin/.shotcut-wrapped + 0x32ce25)
                #26 0x00005fa128968516 main (/nix/store/ybdpsm10pv9vagxp0gxk9q18i5kpryss-shotcut-26.2.26/bin/.shotcut-wrapped + 0x120516)
                #27 0x000074b1ec42b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                #28 0x000074b1ec42b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #29 0x00005fa128969f55 _start (/nix/store/ybdpsm10pv9vagxp0gxk9q18i5kpryss-shotcut-26.2.26/bin/.shotcut-wrapped + 0x121f55)
                
                Stack trace of thread 50628:
                #0  0x000074b1ec4a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000074b1ec49a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000074b1ec49a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000074b1ec51778e __poll (libc.so.6 + 0x11778e)
                #4  0x000074b1e7b65e7e _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0xa1e7e)
                #5  0x000074b1ecfb9188 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3b9188)
                #6  0x000074b1ec49dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x000074b1ec52563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 50629:
                #0  0x000074b1ec4a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000074b1ec49a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000074b1ec49a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000074b1ec49d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000074b1d4f46809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                #5  0x000074b1d4ef951c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                #6  0x000074b1d4f46738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                #7  0x000074b1ec49dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000074b1ec52563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 50630:
                #0  0x000074b1ec4a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000074b1ec49a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000074b1ec49a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000074b1ec49d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000074b1d4f46809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                #5  0x000074b1d4ef951c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                #6  0x000074b1d4f46738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                #7  0x000074b1ec49dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000074b1ec52563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 50627:
                #0  0x000074b1ec4a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000074b1ec49a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000074b1ec49a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000074b1ec49d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000074b1ecfc1e7c _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3c1e7c)
                #5  0x000074b1e7b65e20 _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0xa1e20)
                #6  0x000074b1ecfb9188 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3b9188)
                #7  0x000074b1ec49dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000074b1ec52563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 50626:
                #0  0x000074b1ec4a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000074b1ec49a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000074b1ec49a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000074b1ec517d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x000074b1ecb04308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x000074b1ecb04adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x000074b1ed112d0d _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x512d0d)
                #7  0x000074b1ecdc99ab _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c99ab)
                #8  0x000074b1ecefa375 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2fa375)
                #9  0x000074b1ef55fbc1 _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x45bc1)
                #10 0x000074b1ecfb9188 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3b9188)
                #11 0x000074b1ec49dd53 start_thread (libc.so.6 + 0x9dd53)
                #12 0x000074b1ec52563c __clone3 (libc.so.6 + 0x12563c)
                ELF object binary architecture: AMD x86-64


### Steps to reproduce

- Install NixOS 26.05
- Add shotcut to system packages
- Launch Shotcut
- Shotcut immediately crashes

### Expected behaviour

Shotcut launches

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260611.a037402`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/9figz32vbiblaw5x3li1hc8q9qwlwf27-source`


### Notify maintainers

@woffs 
@peti 
@nick-linux8 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/533958
