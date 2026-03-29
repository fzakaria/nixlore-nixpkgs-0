From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.skanlite: crash with "Could not register app ID"
Date: Sun, 29 Mar 2026 09:36:54 +0000
Message-ID: <504647.c4149793547@nixpkgs.nixlore.dev>
In-Reply-To: <504647@nixpkgs.nixlore.dev>
References: <504647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504647#issuecomment-4149793547
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here:
```console
           PID: 16756 (.skanlite-wrapp)
           UID: 1000 (myname)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Sun 2026-03-29 11:27:21 CEST (7min ago)
  Command Line: skanlite
    Executable: /nix/store/v66dvxiw8cjjz7984h3cwkjqs2ygglcf-skanlite-25.12.3/bin/.skanlite-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.kde.konsole-10998.scope/tab(13580).scope
          Unit: user@1000.service
     User Unit: app-org.kde.konsole-10998.scope
         Slice: user-1000.slice
     Owner UID: 1000 (myname)
       Boot ID: 6d11202fdae343de81e1bd865d2941d6
    Machine ID: 567cdc351b0f4d9e9bebabae3f3d7257
      Hostname: mycomputername
       Storage: /var/lib/systemd/coredump/core.\x2eskanlite-wrapp.1000.6d11202fdae343de81e1bd865d2941d6.16756.1774776441000000.zst (present)
  Size on Disk: 2.8M
       Message: Process 16756 (.skanlite-wrapp) of user 1000 dumped core.
                
                Module libsane-net.so.1 without build-id.
                Module libsane-abaton.so.1 without build-id.
                Module libsane-agfafocus.so.1 without build-id.
                Module libsane-apple.so.1 without build-id.
                Module libsane-artec.so.1 without build-id.
                Module libsane-artec_eplus48u.so.1 without build-id.
                Module libsane-as6e.so.1 without build-id.
                Module libsane-avision.so.1 without build-id.
                Module libsane-bh.so.1 without build-id.
                Module libsane-canon.so.1 without build-id.
                Module libsane-canon630u.so.1 without build-id.
                Module libsane-canon_dr.so.1 without build-id.
                Module libsane-canon_lide70.so.1 without build-id.
                Module libsane-cardscan.so.1 without build-id.
                Module libsane-coolscan.so.1 without build-id.
                Module libsane-coolscan3.so.1 without build-id.
                Module libsane-dell1600n_net.so.1 without build-id.
                Module libsane-dmc.so.1 without build-id.
                Module libsane-epjitsu.so.1 without build-id.
                Module libsane-epson2.so.1 without build-id.
                Module libsane-epsonds.so.1 without build-id.
                Module libplds4.so without build-id.
                Module libnssutil3.so without build-id.
                Module libnspr4.so without build-id.
                Module libplc4.so without build-id.
                Module libnss3.so without build-id.
                Module libsmime3.so without build-id.
                Module liblcms2.so.2 without build-id.
                Module libopenjp2.so.7 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libXrender.so.1 without build-id.
                Module libpoppler.so.154 without build-id.
                Module libpoppler-glib.so.8 without build-id.
                Module libsane-escl.so.1 without build-id.
                Module libsane-fujitsu.so.1 without build-id.
                Module libsane-genesys.so.1 without build-id.
                Module libsane-gt68xx.so.1 without build-id.
                Module libsane-hp.so.1 without build-id.
                Module libsane-hp3500.so.1 without build-id.
                Module libsharpyuv.so.0 without build-id.
                Module libwebp.so.7 without build-id.
                Module libLerc.so.4 without build-id.
                Module libdeflate.so.0 without build-id.
                Module libtiff.so.6 without build-id.
                Module libsane-hp3900.so.1 without build-id.
                Module libsane-hp4200.so.1 without build-id.
                Module libsane-hp5400.so.1 without build-id.
                Module libsane-hp5590.so.1 without build-id.
                Module libsane-hpljm1005.so.1 without build-id.
                Module libsane-hpsj5s.so.1 without build-id.
                Module libsane-hs2p.so.1 without build-id.
                Module libsane-ibm.so.1 without build-id.
                Module libsane-kodak.so.1 without build-id.
                Module libssp.so.0 without build-id.
                Module libavahi-client.so.3 without build-id.
                Module libavahi-common.so.3 without build-id.
                Module libsane-kodakaio.so.1 without build-id.
                Module libsane-kvs1025.so.1 without build-id.
                Module libsane-kvs20xx.so.1 without build-id.
                Module libsane-kvs40xx.so.1 without build-id.
                Module libsane-leo.so.1 without build-id.
                Module libsane-lexmark.so.1 without build-id.
                Module libsane-ma1509.so.1 without build-id.
                Module libnetsnmp.so.45 without build-id.
                Module libsane-magicolor.so.1 without build-id.
                Module libsane-matsushita.so.1 without build-id.
                Module libsane-microtek.so.1 without build-id.
                Module libsane-microtek2.so.1 without build-id.
                Module libieee1284.so.3 without build-id.
                Module libsane-mustek.so.1 without build-id.
                Module libsane-mustek_usb.so.1 without build-id.
                Module libsane-mustek_usb2.so.1 without build-id.
                Module libsane-nec.so.1 without build-id.
                Module libsane-niash.so.1 without build-id.
                Module libsane-pie.so.1 without build-id.
                Module libsane-pieusb.so.1 without build-id.
                Module libsane-pixma.so.1 without build-id.
                Module libsane-plustek.so.1 without build-id.
                Module libsane-qcam.so.1 without build-id.
                Module libsane-ricoh.so.1 without build-id.
                Module libsane-ricoh2.so.1 without build-id.
                Module libsane-rts8891.so.1 without build-id.
                Module libsane-s9036.so.1 without build-id.
                Module libsane-sceptre.so.1 without build-id.
                Module libsane-sharp.so.1 without build-id.
                Module libsane-sm3600.so.1 without build-id.
                Module libsane-sm3840.so.1 without build-id.
                Module libsane-snapscan.so.1 without build-id.
                Module libsane-sp15c.so.1 without build-id.
                Module libsane-tamarack.so.1 without build-id.
                Module libsane-teco1.so.1 without build-id.
                Module libsane-teco2.so.1 without build-id.
                Module libsane-teco3.so.1 without build-id.
                Module libsane-u12.so.1 without build-id.
                Module libsane-umax.so.1 without build-id.
                Module libsane-umax1220u.so.1 without build-id.
                Module libv4lconvert.so.0 without build-id.
                Module libv4l2.so.0 without build-id.
                Module libv4l1.so.0 without build-id.
                Module libsane-v4l.so.1 without build-id.
                Module libsane-xerox_mfp.so.1 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libopus.so.0 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libFLAC.so.14 without build-id.
                Module libunistring.so.5 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libselinux.so.1 without build-id.
                Module libpsl.so.5 without build-id.
                Module libssh2.so.1 without build-id.
                Module libidn2.so.0 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libngtcp2.so.16 without build-id.
                Module libngtcp2_crypto_ossl.so.0 without build-id.
                Module libnghttp3.so.9 without build-id.
                Module libogg.so.0 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module libduktape.so.207 without build-id.
                Module libltdl.so.7 without build-id.
                Module libvorbisfile.so.3 without build-id.
                Module libimobiledevice-glue-1.0.so.0 without build-id.
                Module libusbmuxd-2.0.so.7 without build-id.
                Module libxml2.so.16 without build-id.
                Module libusb-1.0.so.0 without build-id.
                Module libpulse.so.0 without build-id.
                Module liblzma.so.5 without build-id.
                Module libgomp.so.1 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libpxbackend-1.0.so without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libcanberra.so.0 without build-id.
                Module libplist-2.0.so.4 without build-id.
                Module libimobiledevice-1.0.so.6 without build-id.
                Module libsane.so.1 without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libxcb-res.so.0 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libXext.so.6 without build-id.
                Module libpcre2-16.so.0 without build-id.
                Module libb2.so.1 without build-id.
                Module libdouble-conversion.so.3 without build-id.
                Module libicudata.so.76 without build-id.
                Module libicuuc.so.76 without build-id.
                Module libicui18n.so.76 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libmd4c.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpng16.so.16 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libEGL.so.1 without build-id.
                Module libvulkan.so without build-id.
                Module libxcb.so.1 without build-id.
                Module libproxy.so.1 without build-id.
                Module libz.so.1 without build-id.
                Module libzstd.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libX11.so.6 without build-id.
                Module libattr.so.1 without build-id.
                Module libacl.so.1 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libOpenGL.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Stack trace of thread 16756:
                #0  0x00007f2530e93d00 _ZN9KSaneCore6Option8setValueERK8QVariant (libKSaneCore6.so.1 + 0x22d00)
                #1  0x00007f2530e865d6 _ZN9KSaneCore9Interface13setOptionsMapERK4QMapI7QStringS2_E (libKSaneCore6.so.1 + 0x155d6)
                #2  0x00007f2533f270de _ZN10KSaneIface11KSaneWidget15setOptionValuesERK4QMapI7QStringS2_E (libKSaneWidgets6.so.6 + 0x2f0de)
                #3  0x000055d346789947 _ZN8Skanlite19applyScannerOptionsERK4QMapI7QStringS1_E (/nix/store/v66dvxiw8cjjz7984h3cwkjqs2ygglcf-skanlite-25.12.3/bin/.skanlite-wrapped + 0x14947)
                #4  0x000055d34678cb53 _ZN8Skanlite18loadScannerOptionsEv.part.0 (/nix/store/v66dvxiw8cjjz7984h3cwkjqs2ygglcf-skanlite-25.12.3/bin/.skanlite-wrapped + 0x17b53)
                #5  0x000055d346790a98 _ZN8SkanliteC2ERK7QStringP7QWidget (/nix/store/v66dvxiw8cjjz7984h3cwkjqs2ygglcf-skanlite-25.12.3/bin/.skanlite-wrapped + 0x1ba98)
                #6  0x000055d3467881a2 main (/nix/store/v66dvxiw8cjjz7984h3cwkjqs2ygglcf-skanlite-25.12.3/bin/.skanlite-wrapped + 0x131a2)
                #7  0x00007f2530c2b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                #8  0x00007f2530c2b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #9  0x000055d346788405 _start (/nix/store/v66dvxiw8cjjz7984h3cwkjqs2ygglcf-skanlite-25.12.3/bin/.skanlite-wrapped + 0x13405)
                
                Stack trace of thread 16757:
                #0  0x00007f2530ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f2530c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f2530c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f2530c9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007f25317b212c _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3b212c)
                #5  0x00007f252fd68a60 _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0x9ba60)
                #6  0x00007f25317a941f _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a941f)
                #7  0x00007f2530c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007f2530d2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 16759:
                #0  0x00007f2530ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f2530c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f2530c9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007f2530d17d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007f2530603278 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66278)
                #5  0x00007f2530603a2f g_main_context_iteration (libglib-2.0.so.0 + 0x66a2f)
                #6  0x00007f25318fe7cd _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4fe7cd)
                #7  0x00007f25315cdd2b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1cdd2b)
                #8  0x00007f25316faa3a _ZN7QThread4execEv (libQt6Core.so.6 + 0x2faa3a)
                #9  0x00007f2533161881 _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x45881)
                #10 0x00007f25317a941f _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a941f)
                #11 0x00007f2530c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #12 0x00007f2530d2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 16762:
                #0  0x00007f2530ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f2530c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f2530c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f2530c9d400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x00007f25317b2093 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3b2093)
                #5  0x00007f25316ff2ca _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x2ff2ca)
                #6  0x00007f25317a941f _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a941f)
                #7  0x00007f2530c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007f2530d2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 16758:
                #0  0x00007f2530ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f2530c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f2530c9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007f2530d1778e __poll (libc.so.6 + 0x11778e)
                #4  0x00007f252fd68ac2 _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0x9bac2)
                #5  0x00007f25317a941f _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a941f)
                #6  0x00007f2530c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007f2530d2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 16822:
                #0  0x00007f2530ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f2530c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f2530c9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007f2530d1778e __poll (libc.so.6 + 0x11778e)
                #4  0x00007f251993b77d poll_func (libavahi-common.so.3 + 0x977d)
                #5  0x00007f251993b403 avahi_simple_poll_run (libavahi-common.so.3 + 0x9403)
                #6  0x00007f251993b548 avahi_simple_poll_iterate (libavahi-common.so.3 + 0x9548)
                #7  0x00007f251993b72d avahi_simple_poll_loop (libavahi-common.so.3 + 0x972d)
                #8  0x00007f251993b7db thread (libavahi-common.so.3 + 0x97db)
                #9  0x00007f2530c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #10 0x00007f2530d2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 16763:
                #0  0x00007f2530ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f2530c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f2530c9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f2530c9d400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x00007f25317b2093 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3b2093)
                #5  0x00007f25316ff2ca _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x2ff2ca)
                #6  0x00007f25317a941f _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a941f)
                #7  0x00007f2530c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007f2530d2563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 16761:
                #0  0x00007f2530ca6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f2530c9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f2530c9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007f2530d1778e __poll (libc.so.6 + 0x11778e)
                #4  0x00007f252afec695 linux_udev_event_thread_main (libusb-1.0.so.0 + 0x15695)
                #5  0x00007f2530c9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007f2530d2563c __clone3 (libc.so.6 + 0x12563c)
                ELF object binary architecture: AMD x86-64
```
