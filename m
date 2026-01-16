From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdm?: GNOME crash when connecting Bluetooth headphones
Date: Fri, 16 Jan 2026 18:34:28 +0000
Message-ID: <480778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480778
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Any time I connect my Bluetooth headphones, the GNOME desktop crashes and returns to the login screen within a couple of seconds.

### Steps to reproduce

1. Log into GNOME
2. Connect Bluetooth headphones

### Expected behaviour

Shouldn't crash

### Screenshots

_No response_

### Relevant log output

ThreadPoolForeg dumps core some time while logging into GNOME, _before_ connecting the Bluetooth headphones:

```console
[🡕] Process 14129 (ThreadPoolForeg) of user 1000 dumped core.
Module libltdl.so.7 without build-id.
Module libspeechd.so.2 without build-id.
Module libicudata.so.76 without build-id.
Module libicuuc.so.76 without build-id.
Module libicui18n.so.76 without build-id.
Module libdbusmenu-glib.so.4 without build-id.
Module libdee-1.0.so.4 without build-id.
Module libunity-protocol-private.so.0 without build-id.
Module libunity.so.9 without build-id.
Module libtasn1.so.6 without build-id.
Module libnssckbi.so without build-id.
Module libfreeblpriv3.so without build-id.
Module libsoftokn3.so without build-id.
Module libdconfsettings.so without build-id.
Module libpciaccess.so.0 without build-id.
Module liblzma.so.5 without build-id.
Module libstdc++.so.6 without build-id.
Module libdrm_intel.so.1 without build-id.
Module libdrm_amdgpu.so.1 without build-id.
Module libxshmfence.so.1 without build-id.
Module libxcb-sync.so.1 without build-id.
Module libxcb-randr.so.0 without build-id.
Module libsensors.so.5 without build-id.
Module libzstd.so.1 without build-id.
Module libxcb-xfixes.so.0 without build-id.
Module libxcb-present.so.0 without build-id.
Module libxcb-dri3.so.0 without build-id.
Module libXxf86vm.so.1 without build-id.
Module libxcb-glx.so.0 without build-id.
Module libGLdispatch.so.0 without build-id.
Module libGLX.so.0 without build-id.
Module libGL.so.1 without build-id.
Module libX11-xcb.so.1 without build-id.
Module libbrotlicommon.so.1 without build-id.
Module libdatrie.so.1 without build-id.
Module libxml2.so.16 without build-id.
Module libjson-glib-1.0.so.0 without build-id.
Module libjpeg.so.62 without build-id.
Module libgraphite2.so.3 without build-id.
Module libXinerama.so.1 without build-id.
Module libXcursor.so.1 without build-id.
Module libbrotlidec.so.1 without build-id.
Module libbz2.so.1 without build-id.
Module libcap.so.2 without build-id.
Module libXdmcp.so.6 without build-id.
Module libXau.so.6 without build-id.
Module libdrm.so.2 without build-id.
Module libthai.so.0 without build-id.
Module libtinysparql-3.0.so.0 without build-id.
Module libXi.so.6 without build-id.
Module libepoxy.so.0 without build-id.
Module libfribidi.so.0 without build-id.
Module libpangoft2-1.0.so.0 without build-id.
Module libharfbuzz.so.0 without build-id.
Module libpangocairo-1.0.so.0 without build-id.
Module libxcb-shm.so.0 without build-id.
Module libxcb-render.so.0 without build-id.
Module libXrender.so.1 without build-id.
Module libfreetype.so.6 without build-id.
Module libfontconfig.so.1 without build-id.
Module libpng16.so.16 without build-id.
Module libplc4.so without build-id.
Module libplds4.so without build-id.
Module libselinux.so.1 without build-id.
Module libz.so.1 without build-id.
Module libffi.so.8 without build-id.
Module libpcre2-8.so.0 without build-id.
Module libgcc_s.so.1 without build-id.
Module libasound.so.2 without build-id.
Module libxkbcommon.so.0 without build-id.
Module libxcb.so.1 without build-id.
Module libexpat.so.1 without build-id.
Module libgbm.so.1 without build-id.
Module libXrandr.so.2 without build-id.
Module libXfixes.so.3 without build-id.
Module libXext.so.6 without build-id.
Module libXdamage.so.1 without build-id.
Module libXcomposite.so.1 without build-id.
Module libX11.so.6 without build-id.
Module libpango-1.0.so.0 without build-id.
Module libsmime3.so without build-id.
Module libnssutil3.so without build-id.
Module libnss3.so without build-id.
Module libnspr4.so without build-id.
Stack trace of thread 14129:
#0  0x000055bcf64cfee5 n/a (/nix/store/d1sv3maqza4b5gp9zsagw05k8wa92qbw-discord-0.0.119/opt/Discord/.Discord-wrapped + 0x671cee5)
#1  0x000055bcf64cfe99 close (/nix/store/d1sv3maqza4b5gp9zsagw05k8wa92qbw-discord-0.0.119/opt/Discord/.Discord-wrapped + 0x671ce99)
#2  0x000055bcf664fc64 n/a (/nix/store/d1sv3maqza4b5gp9zsagw05k8wa92qbw-discord-0.0.119/opt/Discord/.Discord-wrapped + 0x689cc64)
#3  0x000055bcf2d82f75 n/a (/nix/store/d1sv3maqza4b5gp9zsagw05k8wa92qbw-discord-0.0.119/opt/Discord/.Discord-wrapped + 0x2fcff75)
#4  0x000055bcf64e800b n/a (/nix/store/d1sv3maqza4b5gp9zsagw05k8wa92qbw-discord-0.0.119/opt/Discord/.Discord-wrapped + 0x673500b)
#5  0x000055bcf64e7f82 n/a (/nix/store/d1sv3maqza4b5gp9zsagw05k8wa92qbw-discord-0.0.119/opt/Discord/.Discord-wrapped + 0x6734f82)
#6  0x000055bcf64cfee4 n/a (/nix/store/d1sv3maqza4b5gp9zsagw05k8wa92qbw-discord-0.0.119/opt/Discord/.Discord-wrapped + 0x671cee4)
#7  0x000055bcf64cfe99 close (/nix/store/d1sv3maqza4b5gp9zsagw05k8wa92qbw-discord-0.0.119/opt/Discord/.Discord-wrapped + 0x671ce99)
#8  0x00007f97e6765544 write_err_and_exit (libglib-2.0.so.0 + 0xc6544)
#9  0x00007f97e6765adb do_exec (libglib-2.0.so.0 + 0xc6adb)
#10 0x00007f97e6767a24 fork_exec (libglib-2.0.so.0 + 0xc8a24)
#11 0x00007f97e6767bab g_spawn_sync_impl (libglib-2.0.so.0 + 0xc8bab)
#12 0x00007f973e831704 spd_open2 (libspeechd.so.2 + 0x7704)
#13 0x00007f973e831c29 spd_open (libspeechd.so.2 + 0x7c29)
#14 0x000055bcf592c3f5 n/a (/nix/store/d1sv3maqza4b5gp9zsagw05k8wa92qbw-discord-0.0.119/opt/Discord/.Discord-wrapped + 0x5b793f5)
#15 0x000055bcf592bcfc n/a (/nix/store/d1sv3maqza4b5gp9zsagw05k8wa92qbw-discord-0.0.119/opt/Discord/.Discord-wrapped + 0x5b78cfc)
#16 0x000055bcf646f0cf n/a (/nix/store/d1sv3maqza4b5gp9zsagw05k8wa92qbw-discord-0.0.119/opt/Discord/.Discord-wrapped + 0x66bc0cf)
#17 0x000055bcf649df8e n/a (/nix/store/d1sv3maqza4b5gp9zsagw05k8wa92qbw-discord-0.0.119/opt/Discord/.Discord-wrapped + 0x66eaf8e)
#18 0x000055bcf649d6d5 n/a (/nix/store/d1sv3maqza4b5gp9zsagw05k8wa92qbw-discord-0.0.119/opt/Discord/.Discord-wrapped + 0x66ea6d5)
#19 0x000055bcf649d1fe n/a (/nix/store/d1sv3maqza4b5gp9zsagw05k8wa92qbw-discord-0.0.119/opt/Discord/.Discord-wrapped + 0x66ea1fe)
#20 0x000055bcf64b2d45 n/a (/nix/store/d1sv3maqza4b5gp9zsagw05k8wa92qbw-discord-0.0.119/opt/Discord/.Discord-wrapped + 0x66ffd45)
#21 0x000055bcf64b2aed n/a (/nix/store/d1sv3maqza4b5gp9zsagw05k8wa92qbw-discord-0.0.119/opt/Discord/.Discord-wrapped + 0x66ffaed)
#22 0x000055bcf64b2a03 n/a (/nix/store/d1sv3maqza4b5gp9zsagw05k8wa92qbw-discord-0.0.119/opt/Discord/.Discord-wrapped + 0x66ffa03)
#23 0x000055bcf64cfafc n/a (/nix/store/d1sv3maqza4b5gp9zsagw05k8wa92qbw-discord-0.0.119/opt/Discord/.Discord-wrapped + 0x671cafc)
#24 0x00007f97e509a97a start_thread (libc.so.6 + 0x9a97a)
#25 0x00007f97e5122d2c __clone3 (libc.so.6 + 0x122d2c)
ELF object binary architecture: AMD x86-64
```

The following core dumps happen when I connect the headphones:

```console
[🡕] Process 11276 (.gsd-media-keys) of user 1000 dumped core.
Module /nix/store/hfbys577ayqpvgwa0dws7kllr0hcbl94-gnome-settings-daemon-49.1/libexec/.gsd-media-keys-wrapped without build-id.
Module libdconfsettings.so without build-id.
Module libmp3lame.so.0 without build-id.
Module libmpg123.so.0 without build-id.
Module libopus.so.0 without build-id.
Module libvorbisenc.so.2 without build-id.
Module libFLAC.so.14 without build-id.
Module libsndfile.so.1 without build-id.
Module libxml2.so.16 without build-id.
Module libcap.so.2 without build-id.
Module libjpeg.so.62 without build-id.
Module libpng16.so.16 without build-id.
Module libogg.so.0 without build-id.
Module libvorbis.so.0 without build-id.
Module libpulsecommon-17.0.so without build-id.
Module libseccomp.so.2 without build-id.
Module libxkbregistry.so.0 without build-id.
Module libpcre2-8.so.0 without build-id.
Module libffi.so.8 without build-id.
Module libselinux.so.1 without build-id.
Module libz.so.1 without build-id.
Module libltdl.so.7 without build-id.
Module libvorbisfile.so.3 without build-id.
Module libgudev-1.0.so.0 without build-id.
Module libupower-glib.so.3 without build-id.
Module libasound.so.2 without build-id.
Module libpulse-mainloop-glib.so.0 without build-id.
Module libpulse.so.0 without build-id.
Module libcanberra.so.0 without build-id.
Module libgsd.so without build-id.
Stack trace of thread 11276:
#0  0x00007f2950c9caac __pthread_kill_implementation (libc.so.6 + 0x9caac)
#1  0x00007f2950c4190e raise (libc.so.6 + 0x4190e)
#2  0x00007f2950c28942 abort (libc.so.6 + 0x28942)
#3  0x00007f295125e102 g_assertion_message.cold (libglib-2.0.so.0 + 0x24102)
#4  0x00007f29512d0373 g_assertion_message_expr (libglib-2.0.so.0 + 0x96373)
#5  0x00005557b32e61a4 gvc_mixer_stream_get_port (/nix/store/hfbys577ayqpvgwa0dws7kllr0hcbl94-gnome-settings-daemon-49.1/libexec/.gsd-media-keys-wrapped + 0x221a4)
#6  0x00005557b32df515 gvc_mixer_control_lookup_device_from_stream (/nix/store/hfbys577ayqpvgwa0dws7kllr0hcbl94-gnome-settings-daemon-49.1/libexec/.gsd-media-keys-wrapped + 0x1b515)
#7  0x00005557b32df74d on_default_sink_port_notify (/nix/store/hfbys577ayqpvgwa0dws7kllr0hcbl94-gnome-settings-daemon-49.1/libexec/.gsd-media-keys-wrapped + 0x1b74d)
#8  0x00007f29513b349e g_closure_invoke (libgobject-2.0.so.0 + 0x1849e)
#9  0x00007f29513c8e1b signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2de1b)
#10 0x00007f29513ca95a signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2f95a)
#11 0x00007f29513d07ed g_signal_emit_valist (libgobject-2.0.so.0 + 0x357ed)
#12 0x00007f29513d08bf g_signal_emit (libgobject-2.0.so.0 + 0x358bf)
#13 0x00007f29513b7a54 g_object_dispatch_properties_changed (libgobject-2.0.so.0 + 0x1ca54)
#14 0x00007f29513bc183 g_object_notify_by_pspec (libgobject-2.0.so.0 + 0x21183)
#15 0x00005557b32e6289 gvc_mixer_stream_set_port (/nix/store/hfbys577ayqpvgwa0dws7kllr0hcbl94-gnome-settings-daemon-49.1/libexec/.gsd-media-keys-wrapped + 0x22289)
#16 0x00005557b32e0e87 update_sink (/nix/store/hfbys577ayqpvgwa0dws7kllr0hcbl94-gnome-settings-daemon-49.1/libexec/.gsd-media-keys-wrapped + 0x1ce87)
#17 0x00007f29511e1094 context_get_sink_info_callback (libpulse.so.0 + 0x1f094)
#18 0x00007f29507d3e18 run_action (libpulsecommon-17.0.so + 0x48e18)
#19 0x00007f29507d41d0 pa_pdispatch_run (libpulsecommon-17.0.so + 0x491d0)
#20 0x00007f29511d5107 pstream_packet_callback (libpulse.so.0 + 0x13107)
#21 0x00007f29507d6c0f do_read (libpulsecommon-17.0.so + 0x4bc0f)
#22 0x00007f29507d9c97 do_pstream_read_write (libpulsecommon-17.0.so + 0x4ec97)
#23 0x00007f295160d629 dispatch_func (libpulse-mainloop-glib.so.0 + 0x2629)
#24 0x00007f295129c9ed g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x629ed)
#25 0x00007f295129fe78 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65e78)
#26 0x00007f29512a070f g_main_context_iteration (libglib-2.0.so.0 + 0x6670f)
#27 0x00007f29514feda5 g_application_run (libgio-2.0.so.0 + 0xfeda5)
#28 0x00005557b32dac3f gsd_main_helper (/nix/store/hfbys577ayqpvgwa0dws7kllr0hcbl94-gnome-settings-daemon-49.1/libexec/.gsd-media-keys-wrapped + 0x16c3f)
#29 0x00007f2950c2a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
#30 0x00007f2950c2a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
#31 0x00005557b32d0a75 _start (/nix/store/hfbys577ayqpvgwa0dws7kllr0hcbl94-gnome-settings-daemon-49.1/libexec/.gsd-media-keys-wrapped + 0xca75)
Stack trace of thread 11516:
#0  0x00007f2950d14a10 ppoll (libc.so.6 + 0x114a10)
#1  0x00007f295129ff68 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65f68)
#2  0x00007f29512a070f g_main_context_iteration (libglib-2.0.so.0 + 0x6670f)
#3  0x00007f294ffd1acd dconf_gdbus_worker_thread (libdconfsettings.so + 0xdacd)
#4  0x00007f29512d389d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
#5  0x00007f2950c9a97a start_thread (libc.so.6 + 0x9a97a)
#6  0x00007f2950d22d2c __clone3 (libc.so.6 + 0x122d2c)
Stack trace of thread 11327:
#0  0x00007f2950d208bd syscall (libc.so.6 + 0x1208bd)
#1  0x00007f29512d3129 g_cond_wait (libglib-2.0.so.0 + 0x99129)
#2  0x00007f2951263cab g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29cab)
#3  0x00007f29512d3b8f g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x99b8f)
#4  0x00007f29512d389d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
#5  0x00007f2950c9a97a start_thread (libc.so.6 + 0x9a97a)
#6  0x00007f2950d22d2c __clone3 (libc.so.6 + 0x122d2c)
Stack trace of thread 11333:
#0  0x00007f2950d14a10 ppoll (libc.so.6 + 0x114a10)
#1  0x00007f295129ff68 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65f68)
#2  0x00007f29512a0967 g_main_loop_run (libglib-2.0.so.0 + 0x66967)
#3  0x00007f295154180e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x14180e)
#4  0x00007f29512d389d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
#5  0x00007f2950c9a97a start_thread (libc.so.6 + 0x9a97a)
#6  0x00007f2950d22d2c __clone3 (libc.so.6 + 0x122d2c)
Stack trace of thread 11328:
#0  0x00007f2950d14a10 ppoll (libc.so.6 + 0x114a10)
#1  0x00007f295129ff68 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65f68)
#2  0x00007f29512a070f g_main_context_iteration (libglib-2.0.so.0 + 0x6670f)
#3  0x00007f29512a0761 glib_worker_main (libglib-2.0.so.0 + 0x66761)
#4  0x00007f29512d389d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
#5  0x00007f2950c9a97a start_thread (libc.so.6 + 0x9a97a)
#6  0x00007f2950d22d2c __clone3 (libc.so.6 + 0x122d2c)
Stack trace of thread 15568:
#0  0x00007f2950d208bd syscall (libc.so.6 + 0x1208bd)
#1  0x00007f29512d3610 g_cond_wait_until (libglib-2.0.so.0 + 0x99610)
#2  0x00007f2951263c6b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29c6b)
#3  0x00007f2951264342 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a342)
#4  0x00007f29512d3f3f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x99f3f)
#5  0x00007f29512d389d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
#6  0x00007f2950c9a97a start_thread (libc.so.6 + 0x9a97a)
#7  0x00007f2950d22d2c __clone3 (libc.so.6 + 0x122d2c)
ELF object binary architecture: AMD x86-64
```

```console
[🡕] Process 11109 (.gnome-shell-wr) of user 1000 dumped core.
Module libcanberra-pulse.so without build-id.
Module libpixbufloader_svg.so without build-id.
Module libmp3lame.so.0 without build-id.
Module libmpg123.so.0 without build-id.
Module libopus.so.0 without build-id.
Module libvorbisenc.so.2 without build-id.
Module libFLAC.so.14 without build-id.
Module libsndfile.so.1 without build-id.
Module libpulsecommon-17.0.so without build-id.
Module libpulse-mainloop-glib.so.0 without build-id.
Module libpulse.so.0 without build-id.
Module libpipewire-module-session-manager.so without build-id.
Module libpipewire-module-metadata.so without build-id.
Module libpipewire-module-adapter.so without build-id.
Module libpipewire-module-client-device.so without build-id.
Module libpipewire-module-client-node.so without build-id.
Module libpipewire-module-protocol-native.so without build-id.
Module libpipewire-module-rt.so without build-id.
Module libspa-dbus.so without build-id.
Module p11-kit-trust.so without build-id.
Module libgiognutls.so without build-id.
Module libgiognomeproxy.so without build-id.
Module libkeyutils.so.1 without build-id.
Module libkrb5support.so.0 without build-id.
Module libcom_err.so.3 without build-id.
Module libk5crypto.so.3 without build-id.
Module libkrb5.so.3 without build-id.
Module libgssapi_krb5.so.2 without build-id.
Module libssh2.so.1 without build-id.
Module libngtcp2.so.16 without build-id.
Module libngtcp2_crypto_ossl.so.0 without build-id.
Module libnghttp3.so.9 without build-id.
Module libcares.so.2 without build-id.
Module libduktape.so.207 without build-id.
Module libpxbackend-1.0.so without build-id.
Module libproxy.so.1 without build-id.
Module libcrypt.so.2 without build-id.
Module libaccountsservice.so.0 without build-id.
Module libgeocode-glib-2.so.0 without build-id.
Module libgweather-4.so.0 without build-id.
Module libgeoclue-2.so.0 without build-id.
Module libnghttp2.so.14 without build-id.
Module libpsl.so.5 without build-id.
Module libibus-1.0.so.5 without build-id.
Module libssp.so.0 without build-id.
Module libavahi-client.so.3 without build-id.
Module libavahi-common.so.3 without build-id.
Module liblzo2.so.2 without build-id.
Module libsharpyuv.so.0 without build-id.
Module libwebp.so.7 without build-id.
Module libLerc.so.4 without build-id.
Module libdeflate.so.0 without build-id.
Module libjson-glib-1.0.so.0 without build-id.
Module libdav1d.so.7 without build-id.
Module libunwind.so.8 without build-id.
Module liborc-0.4.so.0 without build-id.
Module libcups.so.2 without build-id.
Module libtiff.so.6 without build-id.
Module libvulkan.so.1 without build-id.
Module libtinysparql-3.0.so.0 without build-id.
Module librsvg-2.so.2 without build-id.
Module libgstplay-1.0.so.0 without build-id.
Module libepoxy.so.0 without build-id.
Module libharfbuzz-subset.so.0 without build-id.
Module libupower-glib.so.3 without build-id.
Module libgnome-bluetooth-3.0.so.13 without build-id.
Module libspa-journal.so without build-id.
Module libspa-support.so without build-id.
Module libpciaccess.so.0 without build-id.
[omitted many more pages]
```

```console
[🡕] Process 11611 (wireplumber) of user 1000 dumped core.
Module /nix/store/mjlgvcf2k2y45amgh6sx0252nmq9046z-wireplumber-0.5.13/bin/wireplumber without build-id.
Module libatomic.so.1 without build-id.
Module liblttng-ust-common.so.1 without build-id.
Module liblttng-ust-tracepoint.so.1 without build-id.
Module libnuma.so.1 without build-id.
Module libyaml-0.so.2 without build-id.
Module liblttng-ust.so.1 without build-id.
Module libgcc_s.so.1 without build-id.
Module libstdc++.so.6 without build-id.
Module libcamera-base.so.0.5 without build-id.
Module libcamera.so.0.5 without build-id.
Module libspa-libcamera.so without build-id.
Module libpipewire-module-spa-node-factory.so without build-id.
Module liblc3.so.1 without build-id.
Module libusb-1.0.so.0 without build-id.
Module libbluetooth.so.3 without build-id.
Module libsbc.so.1 without build-id.
Module libspa-bluez5.so without build-id.
Module libwireplumber-module-logind.so without build-id.
Module libpipewire-module-adapter.so without build-id.
Module libpipewire-module-client-node.so without build-id.
Module libwireplumber-module-file-monitor-api.so without build-id.
Module libwireplumber-module-reserve-device.so without build-id.
[omitted]
```

```console
[🡕] Process 15968 (.ibus-daemon-wr) of user 60578 dumped core.
Module /nix/store/fb235avm2dy2lzi04zbsz4whv53az3lr-ibus-1.5.33/bin/.ibus-daemon-wrapped without build-id.
Module libpcre2-8.so.0 without build-id.
Module libffi.so.8 without build-id.
Module libselinux.so.1 without build-id.
Module libz.so.1 without build-id.
Module libibus-1.0.so.5 without build-id.
Stack trace of thread 15968:
#0  0x00007fd8f3f0e12f g_log_structured_array (libglib-2.0.so.0 + 0x6f12f)
#1  0x00007fd8f3f0e617 g_log_default_handler (libglib-2.0.so.0 + 0x6f617)
#2  0x00007fd8f3f0e8bc g_logv (libglib-2.0.so.0 + 0x6f8bc)
#3  0x00007fd8f3f0ec2f g_log (libglib-2.0.so.0 + 0x6fc2f)
#4  0x000056253bc800b1 bus_server_init (/nix/store/fb235avm2dy2lzi04zbsz4whv53az3lr-ibus-1.5.33/bin/.ibus-daemon-wrapped + 0x1a0b1)
#5  0x000056253bc6f4dd main (/nix/store/fb235avm2dy2lzi04zbsz4whv53az3lr-ibus-1.5.33/bin/.ibus-daemon-wrapped + 0x94dd)
#6  0x00007fd8f3c2a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
#7  0x00007fd8f3c2a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
#8  0x000056253bc6f945 _start (/nix/store/fb235avm2dy2lzi04zbsz4whv53az3lr-ibus-1.5.33/bin/.ibus-daemon-wrapped + 0x9945)
Stack trace of thread 16030:
#0  0x00007fd8f3d14a10 ppoll (libc.so.6 + 0x114a10)
#1  0x00007fd8f3f04f68 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65f68)
#2  0x00007fd8f3f0570f g_main_context_iteration (libglib-2.0.so.0 + 0x6670f)
#3  0x00007fd8f3f05761 glib_worker_main (libglib-2.0.so.0 + 0x66761)
#4  0x00007fd8f3f3889d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
#5  0x00007fd8f3c9a97a start_thread (libc.so.6 + 0x9a97a)
#6  0x00007fd8f3d22d2c __clone3 (libc.so.6 + 0x122d2c)
ELF object binary architecture: AMD x86-64
```

[another four or so .ibus-daemon-wr processes also crash, omitted.]

### Additional context

Reverting to an older configuration doesn't seem to help, so this could be a hardware issue. memtest86+ passed, though. Not sure what else to check.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"home-manager, nixos, nixos-hardware, nixos-stable-24.05"`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`

### Notify maintainers

@bobby285271 @dasj19 @hedning @jtojnar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480778
