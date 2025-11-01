From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox, thunderbird: enable LTO on Darwin
Date: Sat, 01 Nov 2025 10:43:24 +0000
Message-ID: <457369.c3476186256@nixpkgs.nixlore.dev>
In-Reply-To: <457369@nixpkgs.nixlore.dev>
References: <457369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457369#issuecomment-3476186256
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457369 --additional-package firefox-unwrapped.passthru.tests.ltoEnabled --additional-package firefox-unwrapped.passthru.tests.ltoDisabled --additional-package thunderbird-unwrapped.passthru.tests.ltoDisabled --additional-package thunderbird-unwrapped.passthru.tests.ltoEnabled`
Commit: `ef079ae67dc2e5620b621bb939596afeae04b04f`

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- firefox-devedition-unwrapped
- firefox-devedition-unwrapped.symbols
- thunderbird-140-unwrapped (thunderbird-esr-unwrapped, thunderbirdPackages.thunderbird-140, thunderbirdPackages.thunderbird-esr)
- thunderbird-140-unwrapped.symbols (thunderbird-esr-unwrapped.symbols, thunderbirdPackages.thunderbird-140.symbols, thunderbirdPackages.thunderbird-esr.symbols)

  :white_check_mark: 13 packages built:

- firefox-beta-unwrapped
- firefox-beta-unwrapped.symbols
- firefox-esr-unwrapped (firefox-esr-140-unwrapped)
- firefox-esr-unwrapped.symbols (firefox-esr-140-unwrapped.symbols)
- firefox-unwrapped (firefox-unwrapped.passthru.tests.ltoEnabled)
- firefox-unwrapped.passthru.tests.ltoDisabled
- firefox-unwrapped.passthru.tests.ltoDisabled.symbols
- firefox-unwrapped.symbols (firefox-unwrapped.passthru.tests.ltoEnabled.symbols)
- librewolf-unwrapped
- thunderbird-unwrapped (thunderbird-latest-unwrapped, thunderbird-unwrapped.passthru.tests.ltoEnabled, thunderbirdPackages.thunderbird, thunderbirdPackages.thunderbird-latest)
- thunderbird-unwrapped.symbols (thunderbird-latest-unwrapped.symbols, thunderbirdPackages.thunderbird-latest.symbols, thunderbirdPackages.thunderbird.symbols)
- thunderbird-unwrapped.passthru.tests.ltoDisabled
- thunderbird-unwrapped.passthru.tests.ltoDisabled.symbols

---
### `aarch64-darwin`

  :white_check_mark: 17 packages built:

- firefox-beta-unwrapped
- firefox-beta-unwrapped.symbols
- firefox-devedition-unwrapped
- firefox-devedition-unwrapped.symbols
- firefox-esr-unwrapped (firefox-esr-140-unwrapped)
- firefox-esr-unwrapped.symbols (firefox-esr-140-unwrapped.symbols)
- firefox-unwrapped (firefox-unwrapped.passthru.tests.ltoEnabled)
- firefox-unwrapped.passthru.tests.ltoDisabled
- firefox-unwrapped.passthru.tests.ltoDisabled.symbols
- firefox-unwrapped.symbols (firefox-unwrapped.passthru.tests.ltoEnabled.symbols)
- librewolf-unwrapped
- thunderbird-140-unwrapped (thunderbird-esr-unwrapped, thunderbirdPackages.thunderbird-140, thunderbirdPackages.thunderbird-esr)
- thunderbird-140-unwrapped.symbols (thunderbird-esr-unwrapped.symbols, thunderbirdPackages.thunderbird-140.symbols, thunderbirdPackages.thunderbird-esr.symbols)
- thunderbird-unwrapped (thunderbird-latest-unwrapped, thunderbird-unwrapped.passthru.tests.ltoEnabled, thunderbirdPackages.thunderbird, thunderbirdPackages.thunderbird-latest)
- thunderbird-unwrapped.symbols (thunderbird-latest-unwrapped.symbols, thunderbirdPackages.thunderbird-latest.symbols, thunderbirdPackages.thunderbird.symbols)
- thunderbird-unwrapped.passthru.tests.ltoDisabled
- thunderbird-unwrapped.passthru.tests.ltoDisabled.symbols

---

Error logs: `x86_64-darwin`

firefox-devedition-unwrapped
<pre>make[3]: Entering directory &#x27;/nix/var/nix/builds/nix-36158-349396351/firefox-144.0/objdir/toolkit/library/build&#x27;
toolkit/library/build/XUL
rm -f ../../../dist/bin/XUL
make[3]: Entering directory &#x27;/nix/var/nix/builds/nix-36158-349396351/firefox-144.0/objdir/media/ffvpx/libavutil&#x27;
media/ffvpx/libavutil/libmozavutil.dylib
rm -f ../../../dist/bin/libmozavutil.dylib
/nix/store/hx30lx1vgirbx06phac9yfm2rh3x5jdn-clang-wrapper-21.1.2/bin/clang++ -isysroot /nix/store/6j39ppry4s1kl33nwrhi6j11blvfdjmr-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk -mmacosx-version-min=11.3 -stdlib=libc++ -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -fstrict-flex-arrays=1 -fno-rtti -pthread -fno-sized-deallocation -fno-aligned-new -ffunction-sections -fdata-sections -fno-math-errno -fno-exceptions -fPIC -gdwarf-4 -O3 -fno-omit-frame-pointer -funwind-tables  -o ../../../dist/bin/XUL -Wl,@/nix/var/nix/builds/nix-36158-349396351/firefox-144.0/objdir/toolkit/library/build/XUL.list   -flto -Wl,-mllvm,-import-instr-limit=10 -Wl,-mllvm,-import-hot-multiplier=30 -fuse-ld=lld -fstack-protector-strong &#x27;-Wl,-U,_OBJC_CLASS_$_NSTouchBar&#x27; &#x27;-Wl,-U,_OBJC_CLASS_$_NSSharingServicePickerTouchBarItem&#x27; &#x27;-Wl,-U,_OBJC_METACLASS_$_NSTouchBar&#x27; &#x27;-Wl,-U,_OBJC_CLASS_$_NSCustomTouchBarItem&#x27; &#x27;-Wl,-U,_OBJC_CLASS_$_NSPopoverTouchBarItem&#x27; -lresolv -Wl,-rpath,@executable_path/../Frameworks/ChannelPrefs.framework -Wl,-dead_strip  -Wl,-object_path_lto,XUL.lto.o/ ../../../js/src/build/libjs_static.a ../../../build/pure_virtual/libpure_virtual.a ../../../x86_64-apple-darwin/release/libgkrust.a ../../../dist/bin/libnss3.dylib ../../../dist/bin/libgkcodecs.dylib ../../../dist/bin/liblgpllibs.dylib ../../../dist/bin/ChannelPrefs ../../../dist/bin/libmozglue.dylib -Wl,-exported_symbols_list,XUL.symbols -dynamiclib -install_name @rpath/XUL -compatibility_version 1 -current_version 1  -framework AuthenticationServices -lbsm -framework IOSurface -framework IOKit -framework AudioToolbox -framework CoreMedia -framework VideoToolbox -Wl,-U,_VTRegisterSupplementalVideoDecoderIfAvailable -Wl,-U,_VTIsHardwareDecodeSupported -framework Accessibility -framework Vision -framework CoreFoundation -framework LocalAuthentication -framework Security -lm -framework Foundation -framework CoreLocation -framework QuartzCore -framework Carbon -framework CoreAudio -framework CoreVideo -framework AudioUnit -framework AddressBook -framework OpenGL -framework ServiceManagement -framework CoreServices -framework ApplicationServices -framework AppKit -framework CoreMIDI -framework SystemConfiguration -framework AVFoundation -weak_framework ScreenCaptureKit -F/nix/store/6j39ppry4s1kl33nwrhi6j11blvfdjmr-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk/System/Library/PrivateFrameworks -framework CoreUI -framework CoreSymbolication -lcups -weak_framework Metal -weak_framework MediaPlayer
/nix/store/hx30lx1vgirbx06phac9yfm2rh3x5jdn-clang-wrapper-21.1.2/bin/clang -isysroot /nix/store/6j39ppry4s1kl33nwrhi6j11blvfdjmr-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk -mmacosx-version-min=11.3 -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -fstrict-flex-arrays=1 -pthread -ffunction-sections -fdata-sections -fno-math-errno -fPIC -gdwarf-4 -O3 -fno-omit-frame-pointer -funwind-tables  -o ../../../dist/bin/libmozavutil.dylib -Wl,@/nix/var/nix/builds/nix-36158-349396351/firefox-144.0/objdir/media/ffvpx/libavutil/libmozavutil_dylib.list   -flto -Wl,-mllvm,-import-instr-limit=10 -Wl,-mllvm,-import-hot-multiplier=30 -fuse-ld=lld -fstack-protector-strong -Wl,-dead_strip  -Wl,-object_path_lto,libmozavutil.dylib.lto.o/  ../../../dist/bin/libgkcodecs.dylib -Wl,-exported_symbols_list,libmozavutil.dylib.symbols -dynamiclib -install_name @rpath/libmozavutil.dylib -compatibility_version 1 -current_version 1  -lm
/nix/var/nix/builds/nix-36158-349396351/mozbuild/srcdirs/firefox-144.0-d0c6b972f1ca/_virtualenvs/build/bin/python -m mozbuild.action.check_binary ../../../dist/bin/libmozavutil.dylib
chmod +x ../../../dist/bin/libmozavutil.dylib
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-36158-349396351/firefox-144.0/objdir/media/ffvpx/libavutil&#x27;
make[3]: Entering directory &#x27;/nix/var/nix/builds/nix-36158-349396351/firefox-144.0/objdir/media/ffvpx/libavcodec&#x27;
media/ffvpx/libavcodec/libmozavcodec.dylib
rm -f ../../../dist/bin/libmozavcodec.dylib
/nix/store/hx30lx1vgirbx06phac9yfm2rh3x5jdn-clang-wrapper-21.1.2/bin/clang++ -isysroot /nix/store/6j39ppry4s1kl33nwrhi6j11blvfdjmr-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk -mmacosx-version-min=11.3 -stdlib=libc++ -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -fstrict-flex-arrays=1 -fno-rtti -pthread -fno-sized-deallocation -fno-aligned-new -ffunction-sections -fdata-sections -fno-math-errno -fno-exceptions -fPIC -gdwarf-4 -O3 -fno-omit-frame-pointer -funwind-tables  -o ../../../dist/bin/libmozavcodec.dylib -Wl,@/nix/var/nix/builds/nix-36158-349396351/firefox-144.0/objdir/media/ffvpx/libavcodec/libmozavcodec_dylib.list   -flto -Wl,-mllvm,-import-instr-limit=10 -Wl,-mllvm,-import-hot-multiplier=30 -fuse-ld=lld -fstack-protector-strong -Wl,-dead_strip  -Wl,-object_path_lto,libmozavcodec.dylib.lto.o/ ../../../build/pure_virtual/libpure_virtual.a ../../../dist/bin/libgkcodecs.dylib ../../../dist/bin/libmozavutil.dylib -Wl,-exported_symbols_list,libmozavcodec.dylib.symbols -dynamiclib -install_name @rpath/libmozavcodec.dylib -compatibility_version 1 -current_version 1  -lm
/nix/var/nix/builds/nix-36158-349396351/mozbuild/srcdirs/firefox-144.0-d0c6b972f1ca/_virtualenvs/build/bin/python -m mozbuild.action.check_binary ../../../dist/bin/libmozavcodec.dylib
chmod +x ../../../dist/bin/libmozavcodec.dylib
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-36158-349396351/firefox-144.0/objdir/media/ffvpx/libavcodec&#x27;
Connection to darwin-build-box.nix-community.org closed by remote host.
client_loop: send disconnect: Broken pipe</pre>

thunderbird-140-unwrapped
<pre>make[3]: Entering directory &#x27;/nix/var/nix/builds/nix-25346-1980737997/thunderbird-140.4.0/objdir/toolkit/library/build&#x27;
toolkit/library/build/XUL
rm -f ../../../dist/bin/XUL
make[3]: Entering directory &#x27;/nix/var/nix/builds/nix-25346-1980737997/thunderbird-140.4.0/objdir/media/ffvpx/libavutil&#x27;
media/ffvpx/libavutil/libmozavutil.dylib
rm -f ../../../dist/bin/libmozavutil.dylib
/nix/store/hx30lx1vgirbx06phac9yfm2rh3x5jdn-clang-wrapper-21.1.2/bin/clang++ -isysroot /nix/store/6j39ppry4s1kl33nwrhi6j11blvfdjmr-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk -mmacosx-version-min=11.3 -stdlib=libc++ -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -fstrict-flex-arrays=1 -fno-rtti -pthread -fno-sized-deallocation -fno-aligned-new -ffunction-sections -fdata-sections -fno-math-errno -fno-exceptions -fPIC -gdwarf-4 -O3 -fno-omit-frame-pointer -funwind-tables  -o ../../../dist/bin/XUL -Wl,@/nix/var/nix/builds/nix-25346-1980737997/thunderbird-140.4.0/objdir/toolkit/library/build/XUL.list   -flto -Wl,-mllvm,-import-instr-limit=10 -Wl,-mllvm,-import-hot-multiplier=30 -fuse-ld=lld -fstack-protector-strong &#x27;-Wl,-U,_OBJC_CLASS_$_NSTouchBar&#x27; &#x27;-Wl,-U,_OBJC_CLASS_$_NSSharingServicePickerTouchBarItem&#x27; &#x27;-Wl,-U,_OBJC_METACLASS_$_NSTouchBar&#x27; &#x27;-Wl,-U,_OBJC_CLASS_$_NSCustomTouchBarItem&#x27; &#x27;-Wl,-U,_OBJC_CLASS_$_NSPopoverTouchBarItem&#x27; -lresolv -Wl,-rpath,@executable_path/../Frameworks/ChannelPrefs.framework -Wl,-dead_strip  -Wl,-object_path_lto,XUL.lto.o/ ../../../js/src/build/libjs_static.a ../../../build/pure_virtual/libpure_virtual.a ../../../x86_64-apple-darwin/release/libgkrust.a ../../../dist/bin/libnss3.dylib ../../../dist/bin/libgkcodecs.dylib ../../../dist/bin/liblgpllibs.dylib ../../../dist/bin/ChannelPrefs ../../../dist/bin/libmozglue.dylib -Wl,-exported_symbols_list,XUL.symbols -dynamiclib -install_name @rpath/XUL -compatibility_version 1 -current_version 1  -framework AuthenticationServices -lbsm -framework IOSurface -framework IOKit -framework AudioToolbox -framework CoreMedia -framework VideoToolbox -Wl,-U,_VTRegisterSupplementalVideoDecoderIfAvailable -Wl,-U,_VTIsHardwareDecodeSupported -framework Accessibility -framework Vision -framework CoreFoundation -framework LocalAuthentication -framework Security -lm -framework Cocoa -framework Foundation -framework CoreLocation -framework QuartzCore -framework Carbon -framework CoreAudio -framework CoreVideo -framework AudioUnit -framework AddressBook -framework OpenGL -framework ServiceManagement -framework CoreServices -framework ApplicationServices -framework AppKit -framework CoreMIDI -framework SystemConfiguration -framework AVFoundation -weak_framework ScreenCaptureKit -F/nix/store/6j39ppry4s1kl33nwrhi6j11blvfdjmr-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk/System/Library/PrivateFrameworks -framework CoreUI -framework CoreSymbolication -lcups -weak_framework Metal -weak_framework MediaPlayer
/nix/store/hx30lx1vgirbx06phac9yfm2rh3x5jdn-clang-wrapper-21.1.2/bin/clang -isysroot /nix/store/6j39ppry4s1kl33nwrhi6j11blvfdjmr-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk -mmacosx-version-min=11.3 -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -fstrict-flex-arrays=1 -pthread -ffunction-sections -fdata-sections -fno-math-errno -fPIC -gdwarf-4 -O3 -fno-omit-frame-pointer -funwind-tables  -o ../../../dist/bin/libmozavutil.dylib -Wl,@/nix/var/nix/builds/nix-25346-1980737997/thunderbird-140.4.0/objdir/media/ffvpx/libavutil/libmozavutil_dylib.list   -flto -Wl,-mllvm,-import-instr-limit=10 -Wl,-mllvm,-import-hot-multiplier=30 -fuse-ld=lld -fstack-protector-strong -Wl,-dead_strip  -Wl,-object_path_lto,libmozavutil.dylib.lto.o/  ../../../dist/bin/libgkcodecs.dylib -Wl,-exported_symbols_list,libmozavutil.dylib.symbols -dynamiclib -install_name @rpath/libmozavutil.dylib -compatibility_version 1 -current_version 1  -lm
/nix/var/nix/builds/nix-25346-1980737997/mozbuild/srcdirs/thunderbird-140.4.0-ec8642e0e339/_virtualenvs/build/bin/python -m mozbuild.action.check_binary ../../../dist/bin/libmozavutil.dylib
chmod +x ../../../dist/bin/libmozavutil.dylib
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-25346-1980737997/thunderbird-140.4.0/objdir/media/ffvpx/libavutil&#x27;
make[3]: Entering directory &#x27;/nix/var/nix/builds/nix-25346-1980737997/thunderbird-140.4.0/objdir/media/ffvpx/libavcodec&#x27;
media/ffvpx/libavcodec/libmozavcodec.dylib
rm -f ../../../dist/bin/libmozavcodec.dylib
/nix/store/hx30lx1vgirbx06phac9yfm2rh3x5jdn-clang-wrapper-21.1.2/bin/clang++ -isysroot /nix/store/6j39ppry4s1kl33nwrhi6j11blvfdjmr-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.sdk -mmacosx-version-min=11.3 -stdlib=libc++ -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -fstrict-flex-arrays=1 -fno-rtti -pthread -fno-sized-deallocation -fno-aligned-new -ffunction-sections -fdata-sections -fno-math-errno -fno-exceptions -fPIC -gdwarf-4 -O3 -fno-omit-frame-pointer -funwind-tables  -o ../../../dist/bin/libmozavcodec.dylib -Wl,@/nix/var/nix/builds/nix-25346-1980737997/thunderbird-140.4.0/objdir/media/ffvpx/libavcodec/libmozavcodec_dylib.list   -flto -Wl,-mllvm,-import-instr-limit=10 -Wl,-mllvm,-import-hot-multiplier=30 -fuse-ld=lld -fstack-protector-strong -Wl,-dead_strip  -Wl,-object_path_lto,libmozavcodec.dylib.lto.o/ ../../../build/pure_virtual/libpure_virtual.a ../../../dist/bin/libgkcodecs.dylib ../../../dist/bin/libmozavutil.dylib -Wl,-exported_symbols_list,libmozavcodec.dylib.symbols -dynamiclib -install_name @rpath/libmozavcodec.dylib -compatibility_version 1 -current_version 1  -lm
/nix/var/nix/builds/nix-25346-1980737997/mozbuild/srcdirs/thunderbird-140.4.0-ec8642e0e339/_virtualenvs/build/bin/python -m mozbuild.action.check_binary ../../../dist/bin/libmozavcodec.dylib
chmod +x ../../../dist/bin/libmozavcodec.dylib
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-25346-1980737997/thunderbird-140.4.0/objdir/media/ffvpx/libavcodec&#x27;
Connection to darwin-build-box.nix-community.org closed by remote host.
client_loop: send disconnect: Broken pipe</pre>
