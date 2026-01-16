From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_android-translation-layer:_0-unstable-2025-09-1?= =?utf-8?q?4_->_0-unstable-2026-0=E2=80=A6?=
Date: Fri, 16 Jan 2026 22:53:27 +0000
Message-ID: <480230.c3762136349@nixpkgs.nixlore.dev>
In-Reply-To: <480230@nixpkgs.nixlore.dev>
References: <480230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480230#issuecomment-3762136349
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for a simple app https://f-droid.org/en/packages/com.sosauce.cutecalc/
```
nix run nixpkgs#android-translation-layer --impure com.sosauce.cutecalc_40002.apk     
construct_classpath: returning >-Djava.library.path=/nix/store/dn5h51srha9v3fh1g5pfyhm0g2s3f76b-android-translation-layer-0-unstable-2025-09-14/lib/java/dex/android_translation_layer/natives:/home/user/.local/share/android_translation_layer/com.sosauce.cutecalc_40002.apk_//lib<
construct_classpath: returning >-Djava.class.path=/nix/store/dn5h51srha9v3fh1g5pfyhm0g2s3f76b-android-translation-layer-0-unstable-2025-09-14/lib/java/dex/android_translation_layer/api-impl.jar:/home/user/Downloads/com.sosauce.cutecalc_40002.apk:/nix/store/dn5h51srha9v3fh1g5pfyhm0g2s3f76b-android-translation-layer-0-unstable-2025-09-14/share/com.google.android.gms.apk:/nix/store/dn5h51srha9v3fh1g5pfyhm0g2s3f76b-android-translation-layer-0-unstable-2025-09-14/lib/java/dex/android_translation_layer/framework-res.apk<
android-translation-layer W 01-17 09:50:48 344217 344217 hidden_api.cc:97] DexFile /nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/java/dex/art/core-oj-hostdex.jar is in boot class path but is not in a known location
android-translation-layer W 01-17 09:50:48 344217 344217 hidden_api.cc:97] DexFile /nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/java/dex/art/apachehttp-hostdex.jar is in boot class path but is not in a known location
android-translation-layer W 01-17 09:50:48 344217 344217 hidden_api.cc:97] DexFile /nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/java/dex/art/apache-xml-hostdex.jar is in boot class path but is not in a known location
android-translation-layer W 01-17 09:50:48 344217 344217 hidden_api.cc:97] DexFile /nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/java/dex/art/bouncycastle-hostdex.jar is in boot class path but is not in a known location
android-translation-layer W 01-17 09:50:48 344217 344217 hidden_api.cc:97] DexFile /nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/java/dex/art/core-junit-hostdex.jar is in boot class path but is not in a known location
android-translation-layer W 01-17 09:50:48 344217 344217 hidden_api.cc:97] DexFile /nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/java/dex/art/core-libart-hostdex.jar is in boot class path but is not in a known location
android-translation-layer W 01-17 09:50:48 344217 344217 hidden_api.cc:97] DexFile /nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/java/dex/art/hamcrest-hostdex.jar is in boot class path but is not in a known location
android-translation-layer W 01-17 09:50:48 344217 344217 hidden_api.cc:97] DexFile /nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/java/dex/art/junit-runner-hostdex.jar is in boot class path but is not in a known location
android-translation-layer W 01-17 09:50:48 344217 344217 hidden_api.cc:97] DexFile /nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/java/dex/art/okhttp-hostdex.jar is in boot class path but is not in a known location
android-translation-layer W 01-17 09:50:48 344217 344217 hidden_api.cc:97] DexFile /nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/java/dex/art/wolfssljni-hostdex.jar is in boot class path but is not in a known location
../linker/linker.c:1324| ERROR: shim bionic linker: library 'libjavacore.so' not found
../linker/linker.c:1324| ERROR: shim bionic linker: library 'libopenjdk.so' not found
android-translation-layer I 01-17 09:50:48 344217 344217 oat_file_assistant.cc:227] Compiling dex file: dex2oat --dex-file=/home/user/Downloads/com.sosauce.cutecalc_40002.apk --oat-file=/home/user/.cache/art/x86_64/home@user@Downloads@com.sosauce.cutecalc_40002.apk@classes.dex --instruction-set=x86_64 --instruction-set-features=-ssse3,-sse4.1,-sse4.2,-avx,-avx2,-popcnt --host --boot-image=/nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/art/../java/dex/art/oat/boot.art
dex2oat I 01-17 09:50:48 359566 359566 dex2oat.cc:3090] dex2oat --dex-file=/home/user/Downloads/com.sosauce.cutecalc_40002.apk --oat-file=/home/user/.cache/art/x86_64/home@user@Downloads@com.sosauce.cutecalc_40002.apk@classes.dex --instruction-set=x86_64 --instruction-set-features=-ssse3,-sse4.1,-sse4.2,-avx,-avx2,-popcnt --host --boot-image=/nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/art/../java/dex/art/oat/boot.art
dex2oat W 01-17 09:50:48 359566 359566 hidden_api.cc:97] DexFile /nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/java/dex/art/core-oj-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:50:48 359566 359566 hidden_api.cc:97] DexFile /nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/java/dex/art/apachehttp-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:50:48 359566 359566 hidden_api.cc:97] DexFile /nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/java/dex/art/apache-xml-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:50:48 359566 359566 hidden_api.cc:97] DexFile /nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/java/dex/art/bouncycastle-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:50:48 359566 359566 hidden_api.cc:97] DexFile /nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/java/dex/art/core-junit-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:50:48 359566 359566 hidden_api.cc:97] DexFile /nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/java/dex/art/core-libart-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:50:48 359566 359566 hidden_api.cc:97] DexFile /nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/java/dex/art/hamcrest-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:50:48 359566 359566 hidden_api.cc:97] DexFile /nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/java/dex/art/junit-runner-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:50:48 359566 359566 hidden_api.cc:97] DexFile /nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/java/dex/art/okhttp-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:50:48 359566 359566 hidden_api.cc:97] DexFile /nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/java/dex/art/wolfssljni-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:50:48 359566 359566 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:50:48 359566 359566 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:50:49 359566 359566 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:50:49 359566 359566 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:50:49 359566 359566 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:50:49 359566 359566 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:50:49 359566 359566 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:50:49 359566 359566 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:50:49 359566 359566 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat I 01-17 09:50:49 359566 359566 dex2oat.cc:2796] dex2oat took 766.335ms (1.512s cpu) (threads: 16) arena alloc=20MB (21703240B) java alloc=2449KB (2508296B) native alloc=14MB (15399600B) free=30MB (31651152B)
android-translation-layer W 01-17 09:50:49 344217 344217 class_loader_context.cc:1180] ClassLoaderContext classpath size mismatch. expected=0, found=1 (PCL[] | PCL[/nix/store/dn5h51srha9v3fh1g5pfyhm0g2s3f76b-android-translation-layer-0-unstable-2025-09-14/lib/java/dex/android_translation_layer/api-impl.jar*240004951])
android-translation-layer W 01-17 09:50:49 344217 344217 oat_file_manager.cc:510] Found duplicate classes, falling back to extracting from APK : /home/user/Downloads/com.sosauce.cutecalc_40002.apk
android-translation-layer W 01-17 09:50:49 344217 344217 oat_file_manager.cc:512] NOTE: This wastes RAM and hurts startup performance.
android-translation-layer W 01-17 09:50:49 344217 344217 oat_file_manager.cc:526] Found duplicated class when checking oat files: 'Landroid/view/autofill/AutofillManager$AutofillCallback;' in /home/user/Downloads/com.sosauce.cutecalc_40002.apk and /nix/store/dn5h51srha9v3fh1g5pfyhm0g2s3f76b-android-translation-layer-0-unstable-2025-09-14/lib/java/dex/android_translation_layer/api-impl.jar
android-translation-layer W 01-17 09:50:49 344217 344217 oat_file_manager.cc:526] 
android-translation-layer W 01-17 09:50:49 344217 344217 class_loader_context.cc:1180] ClassLoaderContext classpath size mismatch. expected=0, found=2 (PCL[] | PCL[/nix/store/dn5h51srha9v3fh1g5pfyhm0g2s3f76b-android-translation-layer-0-unstable-2025-09-14/lib/java/dex/android_translation_layer/api-impl.jar*240004951:/home/user/Downloads/com.sosauce.cutecalc_40002.apk*2683035036])
android-translation-layer W 01-17 09:50:49 344217 344217 oat_file_manager.cc:510] Found duplicate classes, falling back to extracting from APK : /nix/store/dn5h51srha9v3fh1g5pfyhm0g2s3f76b-android-translation-layer-0-unstable-2025-09-14/share/com.google.android.gms.apk
android-translation-layer W 01-17 09:50:49 344217 344217 oat_file_manager.cc:512] NOTE: This wastes RAM and hurts startup performance.
android-translation-layer W 01-17 09:50:49 344217 344217 oat_file_manager.cc:526] Found duplicated class when checking oat files: 'Landroid/support/v4/app/RemoteActionCompatParcelizer;' in /home/user/Downloads/com.sosauce.cutecalc_40002.apk and /nix/store/dn5h51srha9v3fh1g5pfyhm0g2s3f76b-android-translation-layer-0-unstable-2025-09-14/share/com.google.android.gms.apk
android-translation-layer W 01-17 09:50:49 344217 344217 oat_file_manager.cc:526] 
android-translation-layer I 01-17 09:50:49 344217 344217 oat_file_assistant.cc:227] Compiling dex file: dex2oat --dex-file=/nix/store/dn5h51srha9v3fh1g5pfyhm0g2s3f76b-android-translation-layer-0-unstable-2025-09-14/lib/java/dex/android_translation_layer/framework-res.apk --oat-file=/home/user/.cache/art/x86_64/nix@store@dn5h51srha9v3fh1g5pfyhm0g2s3f76b-android-translation-layer-0-unstable-2025-09-14@lib@java@dex@android_translation_layer@framework-res.apk@classes.dex --instruction-set=x86_64 --instruction-set-features=-ssse3,-sse4.1,-sse4.2,-avx,-avx2,-popcnt --host --boot-image=/nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/art/../java/dex/art/oat/boot.art
dex2oat I 01-17 09:50:49 361142 361142 dex2oat.cc:3090] dex2oat --dex-file=/nix/store/dn5h51srha9v3fh1g5pfyhm0g2s3f76b-android-translation-layer-0-unstable-2025-09-14/lib/java/dex/android_translation_layer/framework-res.apk --oat-file=/home/user/.cache/art/x86_64/nix@store@dn5h51srha9v3fh1g5pfyhm0g2s3f76b-android-translation-layer-0-unstable-2025-09-14@lib@java@dex@android_translation_layer@framework-res.apk@classes.dex --instruction-set=x86_64 --instruction-set-features=-ssse3,-sse4.1,-sse4.2,-avx,-avx2,-popcnt --host --boot-image=/nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/art/../java/dex/art/oat/boot.art
dex2oat E 01-17 09:50:49 361142 361142 oat_writer.cc:568] No dex files in zip file '/nix/store/dn5h51srha9v3fh1g5pfyhm0g2s3f76b-android-translation-layer-0-unstable-2025-09-14/lib/java/dex/android_translation_layer/framework-res.apk': Entry not found
dex2oat I 01-17 09:50:49 361142 361142 dex2oat.cc:2796] dex2oat took 10.614ms (886.370us cpu) (threads: 16) 
android-translation-layer W 01-17 09:50:49 344217 344217 oat_file_assistant.cc:230] Failed to compile dex file /nix/store/dn5h51srha9v3fh1g5pfyhm0g2s3f76b-android-translation-layer-0-unstable-2025-09-14/lib/java/dex/android_translation_layer/framework-res.apk: Failed execv(dex2oat --dex-file=/nix/store/dn5h51srha9v3fh1g5pfyhm0g2s3f76b-android-translation-layer-0-unstable-2025-09-14/lib/java/dex/android_translation_layer/framework-res.apk --oat-file=/home/user/.cache/art/x86_64/nix@store@dn5h51srha9v3fh1g5pfyhm0g2s3f76b-android-translation-layer-0-unstable-2025-09-14@lib@java@dex@android_translation_layer@framework-res.apk@classes.dex --instruction-set=x86_64 --instruction-set-features=-ssse3,-sse4.1,-sse4.2,-avx,-avx2,-popcnt --host --boot-image=/nix/store/z8z71yxv53vh3fnd6k70f9shr2xwiwzz-art-standalone-0-unstable-2025-09-03/lib/art/../java/dex/art/oat/boot.art) because non-0 exit status
JVM launched successfully
E/System  (344217): java.lang.Runtime#loadLibrary(String, ClassLoader) is private and will be removed in a future Android release
android-translation-layer E 01-17 09:50:49 344217 344217 AssetsProvider.cpp:39] Failed to open file '/home/user/.local/share/android_translation_layer/com.sosauce.cutecalc_40002.apk_/resources.arsc': No such file or directory
android-translation-layer E 01-17 09:50:49 344217 344217 AssetsProvider.cpp:39] Failed to open file '/home/user/.local/share/android_translation_layer/com.sosauce.cutecalc_40002.apk_/AndroidManifest.xml': No such file or directory
I/wolfssljni(344217): Unable to set FIPS callback without wolfCrypt FIPS code
E/PackageParser(344217): Package com.sosauce.cutecalc has no certificates; ignoring!

(android-translation-layer:344217): Gtk-WARNING **: 09:50:49.390: Theme parser error: default-stylesheet.css:21:2-12: No property named "text-align"

(android-translation-layer:344217): Gtk-WARNING **: 09:50:49.390: Theme parser error: default-stylesheet.css:25:2-12: No property named "text-align"

(android-translation-layer:344217): Gtk-WARNING **: 09:50:49.390: Theme parser error: default-stylesheet.css:29:2-12: No property named "text-align"
creating androidx.startup.InitializationProvider
I/Activity(344217): ActivityIntentInfo{e260b35 com.sosauce.cutecalc/.MainActivity}
gdk_texture_new_from_filename: Unrecognized image file format

(android-translation-layer:344217): Gdk-CRITICAL **: 09:50:49.758: gdk_texture_get_width: assertion 'GDK_IS_TEXTURE (texture)' failed

(android-translation-layer:344217): Gdk-CRITICAL **: 09:50:49.758: gdk_texture_get_height: assertion 'GDK_IS_TEXTURE (texture)' failed

(android-translation-layer:344217): Gdk-CRITICAL **: 09:50:49.758: ../gdk/wayland/gdkshm.c:130: mmap'ping shared memory file failed: Invalid argument

(android-translation-layer:344217): Gdk-ERROR **: 09:50:49.758: Unable to create shared memory pool
*** *** *** *** *** *** *** *** *** *** *** *** *** *** *** ***
Fatal signal 5 (SIGTRAP), code 128 (SI_KERNEL)
OS: Linux 6.18.5-cachyos (x86_64)
Cmdline: <unset>
Thread: 344217 "main"
Registers:
    rax: 0x0000000000000000    rbx: 0x0000000000000000    rcx: 0x0000000000000000    rdx: 0x0000000000000000
    rdi: 0x0000000000000000    rsi: 0x0000000000000000    rbp: 0x00007ffdf1ce3760    rsp: 0x00007ffdf1ce3740
    r8 : 0x0000000000000000    r9 : 0x0000000000000000    r10: 0x0000000000000000    r11: 0x0000000000000000
    r12: 0x00007ffdf1ce37d0    r13: 0x0000000000000007    r14: 0x0000000000000000    r15: 0x0000000000000007
    rip: 0x00007fc389d87c0b    eflags: 0x00000246 [ PF ZF IF ]
     cs: 0x00000033     gs: 0x00000000     fs: 0x00000000

Backtrace:
	#00 pc 000000000004ec0b  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libglib-2.0.so.0.8600.3 (offset 23000) (g_log_writer_default+379)
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S11

	#01 pc 000000000004c16c  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libglib-2.0.so.0.8600.3 (offset 23000) (g_log_structured_array+140)
	#02 pc 000000000004cf34  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libglib-2.0.so.0.8600.3 (offset 23000) (g_log_structured_standard+516)
	#03 pc 000000000040c934  /nix/store/2q23pqf1c03iwdr61pn6anrdbm3iia7r-gtk4-4.20.3/lib/libgtk-4.so.1.2000.3 (offset e9000) (gdk_wayland_display_create_shm_surface+1028)
	#04 pc 000000000040ca33  /nix/store/2q23pqf1c03iwdr61pn6anrdbm3iia7r-gtk4-4.20.3/lib/libgtk-4.so.1.2000.3 (offset e9000) (_gdk_wayland_shm_texture_get_wl_buffer+51)
	#05 pc 0000000000415c1c  /nix/store/2q23pqf1c03iwdr61pn6anrdbm3iia7r-gtk4-4.20.3/lib/libgtk-4.so.1.2000.3 (offset e9000) (gdk_wayland_toplevel_set_property+1196)
	#06 pc 000000000000d4a8  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgobject-2.0.so.0.8600.3 (offset 10000) (object_set_property+168)
	#07 pc 0000000000012b8d  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgobject-2.0.so.0.8600.3 (offset 10000) (g_object_set_valist+541)
	#08 pc 00000000000138b7  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgobject-2.0.so.0.8600.3 (offset 10000) (g_object_set+183)
	#09 pc 00000000000032c2  /nix/store/dn5h51srha9v3fh1g5pfyhm0g2s3f76b-android-translation-layer-0-unstable-2025-09-14/bin/.android-translation-layer-wrapped (offset 4000) (open+7298)
	#10 pc 000000000000818c  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgobject-2.0.so.0.8600.3 (offset 10000) (g_closure_invoke+412)
	#11 pc 000000000001e0aa  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgobject-2.0.so.0.8600.3 (offset 10000) (signal_emit_unlocked_R.isra.0+2122)
	#12 pc 000000000001fb2c  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgobject-2.0.so.0.8600.3 (offset 10000) (signal_emit_valist_unlocked+3964)
	#13 pc 0000000000025784  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgobject-2.0.so.0.8600.3 (offset 10000) (g_signal_emit_valist+52)
	#14 pc 000000000002584f  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgobject-2.0.so.0.8600.3 (offset 10000) (g_signal_emit+143)
	#15 pc 00000000000ba84f  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgio-2.0.so.0.8600.3 (offset 44000) (g_application_open+255)
	#16 pc 00000000000baaef  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgio-2.0.so.0.8600.3 (offset 44000) (g_application_real_local_command_line+591)
	#17 pc 00000000000bacf1  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgio-2.0.so.0.8600.3 (offset 44000) (g_application_run+257)
	#18 pc 0000000000000a6d  /nix/store/dn5h51srha9v3fh1g5pfyhm0g2s3f76b-android-translation-layer-0-unstable-2025-09-14/bin/.android-translation-layer-wrapped (offset 4000) (main+269)
	#19 pc 00000000000024c5  /nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libc.so.6 (offset 28000) (__libc_start_call_main+117)
	#20 pc 0000000000002578  /nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libc.so.6 (offset 28000) (__libc_start_main+136)
	#21 pc 0000000000000ab5  /nix/store/dn5h51srha9v3fh1g5pfyhm0g2s3f76b-android-translation-layer-0-unstable-2025-09-14/bin/.android-translation-layer-wrapped (offset 4000) (_start+37)

Fault message: 
zsh: trace trap  nix run nixpkgs#android-translation-layer --impure 
```
```
❯ nix run .#android-translation-layer --impure ~/Downloads/com.sosauce.cutecalc_40002.apk
android-translation-layer I 01-17 09:52:55 384264 384264 image_space.cc:166] Using an offset of 0xffc78000 from default art base address of 0x60000000
android-translation-layer I 01-17 09:52:55 384264 384264 image_space.cc:180] GenerateImage: dex2oat --image=/home/user/.cache/art//x86_64/nix@store@h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09@lib@art@..@java@dex@art@oat@boot.art --dex-file=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-oj-hostdex.jar --dex-location=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-oj-hostdex.jar --dex-file=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/apachehttp-hostdex.jar --dex-location=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/apachehttp-hostdex.jar --dex-file=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/apache-xml-hostdex.jar --dex-location=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/apache-xml-hostdex.jar --dex-file=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/bouncycastle-hostdex.jar --dex-location=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/bouncycastle-hostdex.jar --dex-file=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-junit-hostdex.jar --dex-location=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-junit-hostdex.jar --dex-file=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-libart-hostdex.jar --dex-location=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-libart-hostdex.jar --dex-file=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/hamcrest-hostdex.jar --dex-location=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/hamcrest-hostdex.jar --dex-file=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/junit-runner-hostdex.jar --dex-location=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/junit-runner-hostdex.jar --dex-file=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/okhttp-hostdex.jar --dex-location=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/okhttp-hostdex.jar --dex-file=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/wolfssljni-hostdex.jar --dex-location=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/wolfssljni-hostdex.jar --oat-file=/home/user/.cache/art//x86_64/nix@store@h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09@lib@art@..@java@dex@art@oat@boot.oat --instruction-set=x86_64 --instruction-set-features=-ssse3,-sse4.1,-sse4.2,-avx,-avx2,-popcnt --base=0x5fc78000 --host
dex2oat I 01-17 09:52:55 384372 384372 dex2oat.cc:3090] dex2oat --image=/home/user/.cache/art//x86_64/nix@store@h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09@lib@art@..@java@dex@art@oat@boot.art --dex-file=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-oj-hostdex.jar --dex-location=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-oj-hostdex.jar --dex-file=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/apachehttp-hostdex.jar --dex-location=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/apachehttp-hostdex.jar --dex-file=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/apache-xml-hostdex.jar --dex-location=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/apache-xml-hostdex.jar --dex-file=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/bouncycastle-hostdex.jar --dex-location=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/bouncycastle-hostdex.jar --dex-file=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-junit-hostdex.jar --dex-location=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-junit-hostdex.jar --dex-file=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-libart-hostdex.jar --dex-location=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-libart-hostdex.jar --dex-file=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/hamcrest-hostdex.jar --dex-location=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/hamcrest-hostdex.jar --dex-file=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/junit-runner-hostdex.jar --dex-location=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/junit-runner-hostdex.jar --dex-file=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/okhttp-hostdex.jar --dex-location=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/okhttp-hostdex.jar --dex-file=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/wolfssljni-hostdex.jar --dex-location=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/wolfssljni-hostdex.jar --oat-file=/home/user/.cache/art//x86_64/nix@store@h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09@lib@art@..@java@dex@art@oat@boot.oat --instruction-set=x86_64 --instruction-set-features=-ssse3,-sse4.1,-sse4.2,-avx,-avx2,-popcnt --base=0x5fc78000 --host
dex2oat I 01-17 09:52:55 384372 384372 parsed_options.cc:559] setting boot class path to /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-oj-hostdex.jar:/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/apachehttp-hostdex.jar:/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/apache-xml-hostdex.jar:/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/bouncycastle-hostdex.jar:/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-junit-hostdex.jar:/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-libart-hostdex.jar:/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/hamcrest-hostdex.jar:/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/junit-runner-hostdex.jar:/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/okhttp-hostdex.jar:/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/wolfssljni-hostdex.jar
dex2oat W 01-17 09:52:56 384372 384372 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-oj-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:56 384372 384372 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/apachehttp-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:56 384372 384372 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/apache-xml-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:56 384372 384372 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/bouncycastle-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:56 384372 384372 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-junit-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:56 384372 384372 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-libart-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:56 384372 384372 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/hamcrest-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:56 384372 384372 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/junit-runner-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:56 384372 384372 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/okhttp-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:56 384372 384372 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/wolfssljni-hostdex.jar is in boot class path but is not in a known location
dex2oat I 01-17 09:52:56 384372 384372 heap.cc:2841] Explicit mark sweep GC freed 3(36KB) AllocSpace objects, 0(0B) LOS objects, 48% free, 4391KB/8487KB, paused 2.286ms total 2.352ms
dex2oat I 01-17 09:52:57 384372 384372 heap.cc:2841] Explicit mark sweep GC freed 17883(3048KB) AllocSpace objects, 0(0B) LOS objects, 66% free, 1342KB/4028KB, paused 813us total 1.394ms
dex2oat I 01-17 09:52:58 384372 384372 dex2oat.cc:2796] dex2oat took 2.774s (4.292s cpu) (threads: 16) arena alloc=9075KB (9293088B) java alloc=1348KB (1380504B) native alloc=39MB (41552192B) free=44MB (46556864B)
android-translation-layer W 01-17 09:52:58 384264 384264 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-oj-hostdex.jar is in boot class path but is not in a known location
android-translation-layer W 01-17 09:52:58 384264 384264 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/apachehttp-hostdex.jar is in boot class path but is not in a known location
android-translation-layer W 01-17 09:52:58 384264 384264 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/apache-xml-hostdex.jar is in boot class path but is not in a known location
android-translation-layer W 01-17 09:52:58 384264 384264 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/bouncycastle-hostdex.jar is in boot class path but is not in a known location
android-translation-layer W 01-17 09:52:58 384264 384264 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-junit-hostdex.jar is in boot class path but is not in a known location
android-translation-layer W 01-17 09:52:58 384264 384264 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-libart-hostdex.jar is in boot class path but is not in a known location
android-translation-layer W 01-17 09:52:58 384264 384264 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/hamcrest-hostdex.jar is in boot class path but is not in a known location
android-translation-layer W 01-17 09:52:58 384264 384264 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/junit-runner-hostdex.jar is in boot class path but is not in a known location
android-translation-layer W 01-17 09:52:58 384264 384264 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/okhttp-hostdex.jar is in boot class path but is not in a known location
android-translation-layer W 01-17 09:52:58 384264 384264 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/wolfssljni-hostdex.jar is in boot class path but is not in a known location
E/[bionic_linker](384264): ../linker/linker.c:1340| ERROR: 
E/[bionic_linker](384264): shim bionic linker: library 'libjavacore.so' not found
E/[bionic_linker](384264): ../linker/linker.c:1340| ERROR: 
E/[bionic_linker](384264): shim bionic linker: library 'libopenjdk.so' not found
android-translation-layer I 01-17 09:52:58 384264 384264 oat_file_assistant.cc:229] Compiling dex file: dex2oat --dex-file=/nix/store/cbypg5xl20349z0xmf518bk3wpsbij44-android-translation-layer-0-unstable-2026-01-08/lib/java/dex/android_translation_layer/api-impl.jar --oat-file=/home/user/.cache/art/x86_64/nix@store@cbypg5xl20349z0xmf518bk3wpsbij44-android-translation-layer-0-unstable-2026-01-08@lib@java@dex@android_translation_layer@api-impl.jar@classes.dex --instruction-set=x86_64 --instruction-set-features=-ssse3,-sse4.1,-sse4.2,-avx,-avx2,-popcnt --host --boot-image=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/art/../java/dex/art/oat/boot.art
dex2oat I 01-17 09:52:58 384398 384398 dex2oat.cc:3090] dex2oat --dex-file=/nix/store/cbypg5xl20349z0xmf518bk3wpsbij44-android-translation-layer-0-unstable-2026-01-08/lib/java/dex/android_translation_layer/api-impl.jar --oat-file=/home/user/.cache/art/x86_64/nix@store@cbypg5xl20349z0xmf518bk3wpsbij44-android-translation-layer-0-unstable-2026-01-08@lib@java@dex@android_translation_layer@api-impl.jar@classes.dex --instruction-set=x86_64 --instruction-set-features=-ssse3,-sse4.1,-sse4.2,-avx,-avx2,-popcnt --host --boot-image=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/art/../java/dex/art/oat/boot.art
dex2oat W 01-17 09:52:58 384398 384398 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-oj-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:58 384398 384398 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/apachehttp-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:58 384398 384398 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/apache-xml-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:58 384398 384398 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/bouncycastle-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:58 384398 384398 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-junit-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:58 384398 384398 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-libart-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:58 384398 384398 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/hamcrest-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:58 384398 384398 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/junit-runner-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:58 384398 384398 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/okhttp-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:58 384398 384398 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/wolfssljni-hostdex.jar is in boot class path but is not in a known location
dex2oat I 01-17 09:52:58 384398 384398 dex2oat.cc:2796] dex2oat took 210.269ms (471.653ms cpu) (threads: 16) arena alloc=6143KB (6291160B) java alloc=2343KB (2399272B) native alloc=6108KB (6254816B) free=14MB (14888736B)
android-translation-layer I 01-17 09:52:58 384264 384264 oat_file_assistant.cc:229] Compiling dex file: dex2oat --dex-file=/home/user/Downloads/com.sosauce.cutecalc_40002.apk --oat-file=/home/user/.cache/art/x86_64/home@user@Downloads@com.sosauce.cutecalc_40002.apk@classes.dex --instruction-set=x86_64 --instruction-set-features=-ssse3,-sse4.1,-sse4.2,-avx,-avx2,-popcnt --host --boot-image=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/art/../java/dex/art/oat/boot.art
dex2oat I 01-17 09:52:58 384415 384415 dex2oat.cc:3090] dex2oat --dex-file=/home/user/Downloads/com.sosauce.cutecalc_40002.apk --oat-file=/home/user/.cache/art/x86_64/home@user@Downloads@com.sosauce.cutecalc_40002.apk@classes.dex --instruction-set=x86_64 --instruction-set-features=-ssse3,-sse4.1,-sse4.2,-avx,-avx2,-popcnt --host --boot-image=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/art/../java/dex/art/oat/boot.art
dex2oat W 01-17 09:52:58 384415 384415 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-oj-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:58 384415 384415 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/apachehttp-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:58 384415 384415 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/apache-xml-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:58 384415 384415 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/bouncycastle-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:58 384415 384415 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-junit-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:58 384415 384415 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-libart-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:58 384415 384415 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/hamcrest-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:58 384415 384415 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/junit-runner-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:58 384415 384415 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/okhttp-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:58 384415 384415 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/wolfssljni-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:59 384415 384415 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:52:59 384415 384415 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:52:59 384415 384415 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:52:59 384415 384415 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:52:59 384415 384415 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:52:59 384415 384415 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:52:59 384415 384415 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:52:59 384415 384415 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:52:59 384415 384415 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat I 01-17 09:52:59 384415 384415 dex2oat.cc:2796] dex2oat took 622.655ms (1.461s cpu) (threads: 16) arena alloc=14MB (15241080B) java alloc=2472KB (2532152B) native alloc=14MB (15400864B) free=22MB (23662688B)
android-translation-layer W 01-17 09:52:59 384264 384264 class_loader_context.cc:1180] ClassLoaderContext classpath size mismatch. expected=0, found=1 (PCL[] | PCL[/nix/store/cbypg5xl20349z0xmf518bk3wpsbij44-android-translation-layer-0-unstable-2026-01-08/lib/java/dex/android_translation_layer/api-impl.jar*3479545714])
android-translation-layer W 01-17 09:52:59 384264 384264 oat_file_manager.cc:510] Found duplicate classes, falling back to extracting from APK : /home/user/Downloads/com.sosauce.cutecalc_40002.apk
android-translation-layer W 01-17 09:52:59 384264 384264 oat_file_manager.cc:512] NOTE: This wastes RAM and hurts startup performance.
android-translation-layer W 01-17 09:52:59 384264 384264 oat_file_manager.cc:526] Found duplicated class when checking oat files: 'Landroid/view/autofill/AutofillManager$AutofillCallback;' in /home/user/Downloads/com.sosauce.cutecalc_40002.apk and /nix/store/cbypg5xl20349z0xmf518bk3wpsbij44-android-translation-layer-0-unstable-2026-01-08/lib/java/dex/android_translation_layer/api-impl.jar
android-translation-layer W 01-17 09:52:59 384264 384264 oat_file_manager.cc:526] 
android-translation-layer I 01-17 09:52:59 384264 384264 oat_file_assistant.cc:229] Compiling dex file: dex2oat --dex-file=/nix/store/cbypg5xl20349z0xmf518bk3wpsbij44-android-translation-layer-0-unstable-2026-01-08/share/com.google.android.gms.apk --oat-file=/home/user/.cache/art/x86_64/nix@store@cbypg5xl20349z0xmf518bk3wpsbij44-android-translation-layer-0-unstable-2026-01-08@share@com.google.android.gms.apk@classes.dex --instruction-set=x86_64 --instruction-set-features=-ssse3,-sse4.1,-sse4.2,-avx,-avx2,-popcnt --host --boot-image=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/art/../java/dex/art/oat/boot.art
dex2oat I 01-17 09:52:59 384432 384432 dex2oat.cc:3090] dex2oat --dex-file=/nix/store/cbypg5xl20349z0xmf518bk3wpsbij44-android-translation-layer-0-unstable-2026-01-08/share/com.google.android.gms.apk --oat-file=/home/user/.cache/art/x86_64/nix@store@cbypg5xl20349z0xmf518bk3wpsbij44-android-translation-layer-0-unstable-2026-01-08@share@com.google.android.gms.apk@classes.dex --instruction-set=x86_64 --instruction-set-features=-ssse3,-sse4.1,-sse4.2,-avx,-avx2,-popcnt --host --boot-image=/nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/art/../java/dex/art/oat/boot.art
dex2oat W 01-17 09:52:59 384432 384432 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-oj-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:59 384432 384432 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/apachehttp-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:59 384432 384432 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/apache-xml-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:59 384432 384432 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/bouncycastle-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:59 384432 384432 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-junit-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:59 384432 384432 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/core-libart-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:59 384432 384432 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/hamcrest-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:59 384432 384432 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/junit-runner-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:59 384432 384432 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/okhttp-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:52:59 384432 384432 hidden_api.cc:97] DexFile /nix/store/h26jiv30yz60zl3cq99far9c14h5j8c2-art-standalone-0-unstable-2025-10-09/lib/java/dex/art/wolfssljni-hostdex.jar is in boot class path but is not in a known location
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<5> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<5> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<5> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<5> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat W 01-17 09:53:01 384432 384432 elf_debug_loc_writer.h:252] Unexpected register location: Kind<3> (This can indicate either a bug in the dexer when generating local variable information, or a bug in ART compiler. Please file a bug at go/art-bug)
dex2oat I 01-17 09:53:01 384432 384432 dex2oat.cc:2796] dex2oat took 2.186s (4.132s cpu) (threads: 16) arena alloc=5785KB (5924744B) java alloc=8545KB (8750288B) native alloc=45MB (47202784B) free=41MB (43122208B)
android-translation-layer W 01-17 09:53:01 384264 384264 class_loader_context.cc:1180] ClassLoaderContext classpath size mismatch. expected=0, found=2 (PCL[] | PCL[/nix/store/cbypg5xl20349z0xmf518bk3wpsbij44-android-translation-layer-0-unstable-2026-01-08/lib/java/dex/android_translation_layer/api-impl.jar*3479545714:/home/user/Downloads/com.sosauce.cutecalc_40002.apk*2683035036])
android-translation-layer W 01-17 09:53:01 384264 384264 oat_file_manager.cc:510] Found duplicate classes, falling back to extracting from APK : /nix/store/cbypg5xl20349z0xmf518bk3wpsbij44-android-translation-layer-0-unstable-2026-01-08/share/com.google.android.gms.apk
android-translation-layer W 01-17 09:53:01 384264 384264 oat_file_manager.cc:512] NOTE: This wastes RAM and hurts startup performance.
android-translation-layer W 01-17 09:53:01 384264 384264 oat_file_manager.cc:526] Found duplicated class when checking oat files: 'Landroid/support/v4/app/RemoteActionCompatParcelizer;' in /nix/store/cbypg5xl20349z0xmf518bk3wpsbij44-android-translation-layer-0-unstable-2026-01-08/share/com.google.android.gms.apk and /home/user/Downloads/com.sosauce.cutecalc_40002.apk
android-translation-layer W 01-17 09:53:01 384264 384264 oat_file_manager.cc:526] 
JVM launched successfully
I/wolfssljni(384264): Unable to set FIPS callback without wolfCrypt FIPS code

(android-translation-layer:384264): Gtk-WARNING **: 09:53:01.799: Theme parser error: default-stylesheet.css:21:2-12: No property named "text-align"

(android-translation-layer:384264): Gtk-WARNING **: 09:53:01.799: Theme parser error: default-stylesheet.css:25:2-12: No property named "text-align"

(android-translation-layer:384264): Gtk-WARNING **: 09:53:01.799: Theme parser error: default-stylesheet.css:29:2-12: No property named "text-align"
creating androidx.startup.InitializationProvider
android-translation-layer I 01-17 09:53:01 384264 384264 heap.cc:3567] WaitForGcToComplete blocked ClassLinker on ClassLinker for 5.207ms
I/Activity(384264): ActivityIntentInfo{d214969 com.sosauce.cutecalc/.MainActivity}
gdk_texture_new_from_filename: Unrecognized image file format

(android-translation-layer:384264): Gdk-CRITICAL **: 09:53:02.069: gdk_texture_get_width: assertion 'GDK_IS_TEXTURE (texture)' failed

(android-translation-layer:384264): Gdk-CRITICAL **: 09:53:02.069: gdk_texture_get_height: assertion 'GDK_IS_TEXTURE (texture)' failed

(android-translation-layer:384264): Gdk-CRITICAL **: 09:53:02.069: ../gdk/wayland/gdkshm.c:130: mmap'ping shared memory file failed: Invalid argument

(android-translation-layer:384264): Gdk-ERROR **: 09:53:02.069: Unable to create shared memory pool
*** *** *** *** *** *** *** *** *** *** *** *** *** *** *** ***
Fatal signal 5 (SIGTRAP), code 128 (SI_KERNEL)
OS: Linux 6.18.5-cachyos (x86_64)
Cmdline: <unset>
Thread: 384264 "main"
Registers:
    rax: 0x0000000000000000    rbx: 0x0000000000000000    rcx: 0x0000000000000000    rdx: 0x0000000000000000
    rdi: 0x0000000000000000    rsi: 0x0000000000000000    rbp: 0x00007ffd3f6fd630    rsp: 0x00007ffd3f6fd610
    r8 : 0x0000000000000000    r9 : 0x0000000000000000    r10: 0x0000000000000000    r11: 0x0000000000000000
    r12: 0x00007ffd3f6fd6a0    r13: 0x0000000000000007    r14: 0x0000000000000000    r15: 0x0000000000000007
    rip: 0x00007fe5d633ac0b    eflags: 0x00000246 [ PF ZF IF ]
     cs: 0x00000033     gs: 0x00000000     fs: 0x00000000

Backtrace:
	#00 pc 000000000004ec0b  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libglib-2.0.so.0.8600.3 (offset 23000) (g_log_writer_default+379)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#01 pc 000000000004c16c  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libglib-2.0.so.0.8600.3 (offset 23000) (g_log_structured_array+140)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#02 pc 000000000004cf34  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libglib-2.0.so.0.8600.3 (offset 23000) (g_log_structured_standard+516)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#03 pc 000000000040c934  /nix/store/2q23pqf1c03iwdr61pn6anrdbm3iia7r-gtk4-4.20.3/lib/libgtk-4.so.1.2000.3 (offset e9000) (gdk_wayland_display_create_shm_surface+1028)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#04 pc 000000000040ca33  /nix/store/2q23pqf1c03iwdr61pn6anrdbm3iia7r-gtk4-4.20.3/lib/libgtk-4.so.1.2000.3 (offset e9000) (_gdk_wayland_shm_texture_get_wl_buffer+51)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#05 pc 0000000000415c1c  /nix/store/2q23pqf1c03iwdr61pn6anrdbm3iia7r-gtk4-4.20.3/lib/libgtk-4.so.1.2000.3 (offset e9000) (gdk_wayland_toplevel_set_property+1196)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#06 pc 000000000000d4a8  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgobject-2.0.so.0.8600.3 (offset 10000) (object_set_property+168)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#07 pc 0000000000012b8d  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgobject-2.0.so.0.8600.3 (offset 10000) (g_object_set_valist+541)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#08 pc 00000000000138b7  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgobject-2.0.so.0.8600.3 (offset 10000) (g_object_set+183)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#09 pc 00000000000033bc  /nix/store/cbypg5xl20349z0xmf518bk3wpsbij44-android-translation-layer-0-unstable-2026-01-08/bin/.android-translation-layer-wrapped (offset 4000) (open+7420)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#10 pc 000000000000818c  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgobject-2.0.so.0.8600.3 (offset 10000) (g_closure_invoke+412)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#11 pc 000000000001e0aa  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgobject-2.0.so.0.8600.3 (offset 10000) (signal_emit_unlocked_R.isra.0+2122)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#12 pc 000000000001fb2c  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgobject-2.0.so.0.8600.3 (offset 10000) (signal_emit_valist_unlocked+3964)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#13 pc 0000000000025784  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgobject-2.0.so.0.8600.3 (offset 10000) (g_signal_emit_valist+52)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#14 pc 000000000002584f  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgobject-2.0.so.0.8600.3 (offset 10000) (g_signal_emit+143)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#15 pc 00000000000ba84f  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgio-2.0.so.0.8600.3 (offset 44000) (g_application_open+255)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#16 pc 00000000000baaef  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgio-2.0.so.0.8600.3 (offset 44000) (g_application_real_local_command_line+591)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#17 pc 00000000000bacf1  /nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/libgio-2.0.so.0.8600.3 (offset 44000) (g_application_run+257)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#18 pc 0000000000000a6d  /nix/store/cbypg5xl20349z0xmf518bk3wpsbij44-android-translation-layer-0-unstable-2026-01-08/bin/.android-translation-layer-wrapped (offset 4000) (main+269)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#19 pc 00000000000024c5  /nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libc.so.6 (offset 28000) (__libc_start_call_main+117)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#20 pc 0000000000002578  /nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libc.so.6 (offset 28000) (__libc_start_main+136)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06

	#21 pc 0000000000000b15  /nix/store/cbypg5xl20349z0xmf518bk3wpsbij44-android-translation-layer-0-unstable-2026-01-08/bin/.android-translation-layer-wrapped (offset 4000) (_start+37)
free(): invalid pointer
art F art/runtime/runtime_common.cc] HandleUnexpectedSignal reentered

art F art/runtime/runtime_common.cc]  S06


Fault message: 
zsh: trace trap  nix run .#android-translation-layer --impure 
```
