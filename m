From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: juce_recommended_lto_flags -> ffat-lto-objects
Date: Wed, 07 Jan 2026 14:48:47 +0000
Message-ID: <477589.c3719221816@nixpkgs.nixlore.dev>
In-Reply-To: <477589@nixpkgs.nixlore.dev>
References: <477589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477589#issuecomment-3719221816
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477589`
Commit: [`ee5b3e0592de0b721215ce2f9f1eb77f3fc026f7`](https://github.com/NixOS/nixpkgs/commit/ee5b3e0592de0b721215ce2f9f1eb77f3fc026f7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee5b3e0592de0b721215ce2f9f1eb77f3fc026f7..pull/477589/head))
Merge: [`134ed9e530382012908a5073ee4a5712c8bb0cc0`](https://github.com/NixOS/nixpkgs/commit/134ed9e530382012908a5073ee4a5712c8bb0cc0)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/20781748840

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- ctagdrc
- dexed
- fire
- qdelay
- ripplerx
- sg-323
- sonobus
- vaporizer2
- zlcompressor
- zlequalizer
- zlsplitter

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- ctagdrc
- dexed
- fire
- qdelay
- ripplerx
- sg-323
- sonobus
- vaporizer2
- zlcompressor
- zlequalizer
- zlsplitter

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- dexed
- fire

  :white_check_mark: 5 packages built:

- qdelay
- sg-323
- zlcompressor
- zlequalizer
- zlsplitter

---

Error logs: `x86_64-darwin`

dexed
<pre>      |       ^
/nix/store/1jfvmacg17fwd9g5l040c5715q9487gr-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__memory/unique_ptr.h:262:71: note: in instantiation of member function &#x27;std::unique_ptr&lt;NSAccessibilityElement&lt;NSAccessibility&gt;, juce::AccessibleObjCClassDeleter&gt;::reset&#x27; requested here
  262 |   _LIBCPP_HIDE_FROM_ABI _LIBCPP_CONSTEXPR_SINCE_CXX23 ~unique_ptr() { reset(); }
      |                                                                       ^
/nix/build/nix-7862-2575618477/source/libs/JUCE/modules/juce_gui_basics/native/accessibility/juce_Accessibility_mac.mm:38:14: note: in instantiation of member function &#x27;std::unique_ptr&lt;NSAccessibilityElement&lt;NSAccessibility&gt;, juce::AccessibleObjCClassDeleter&gt;::~unique_ptr&#x27; requested here
   38 |     explicit AccessibilityNativeImpl (AccessibilityHandler&amp; handler)
      |              ^
/nix/build/nix-7862-2575618477/source/libs/JUCE/modules/juce_gui_basics/native/accessibility/juce_Accessibility_mac.mm:27:13: note: &#x27;juceFreeAccessibilityPlatformSpecificData&#x27; has been marked as being introduced in macOS 10.10 here, but the deployment target is macOS 10.9.0
   27 | static void juceFreeAccessibilityPlatformSpecificData (NSAccessibilityElement&lt;NSAccessibility&gt;*)  {}
      |             ^
/nix/build/nix-7862-2575618477/source/libs/JUCE/modules/juce_gui_basics/native/accessibility/juce_AccessibilitySharedCode_mac.mm:35:9: note: enclose &#x27;juceFreeAccessibilityPlatformSpecificData&#x27; in an @available check to silence this warning
   35 |         juceFreeAccessibilityPlatformSpecificData (element);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[ 55%] Building CXX object Source/CMakeFiles/Dexed.dir/__/libs/JUCE/modules/juce_events/juce_events.mm.o
[ 56%] Building CXX object Source/CMakeFiles/Dexed.dir/__/libs/JUCE/modules/juce_core/juce_core.mm.o
1 error generated.
make[2]: *** [Source/CMakeFiles/Dexed.dir/build.make:559: Source/CMakeFiles/Dexed.dir/__/libs/JUCE/modules/juce_gui_basics/juce_gui_basics.mm.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:497: Source/CMakeFiles/Dexed.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

fire
<pre>[100%] Linking CXX CFBundle shared module Fire_artefacts/Release/VST3/Fire.vst3/Contents/MacOS/Fire
warning: unhandled Platform key FamilyDisplayName
error: tool &#x27;codesign&#x27; not found
-- Replacing invalid signature with ad-hoc signature
warning: unhandled Platform key FamilyDisplayName
error: tool &#x27;codesign&#x27; not found
make[2]: *** [CMakeFiles/Fire_LV2.dir/build.make:265: Fire_artefacts/Release/LV2/Fire.lv2/libFire.so] Segmentation fault: 11
make[2]: *** Deleting file &#x27;Fire_artefacts/Release/LV2/Fire.lv2/libFire.so&#x27;
make[1]: *** [CMakeFiles/Makefile2:387: CMakeFiles/Fire_LV2.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[100%] Built target Fire_CLAP
warning: unhandled Platform key FamilyDisplayName
error: tool &#x27;codesign&#x27; not found
-- Replacing invalid signature with ad-hoc signature
warning: unhandled Platform key FamilyDisplayName
error: tool &#x27;codesign&#x27; not found
removing moduleinfo.json
creating /nix/build/nix-7862-2575618478/source/build/Fire_artefacts/Release/VST3/Fire.vst3
[100%] Built target Fire_VST3
make: *** [Makefile:146: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- dexed
- fire

  :white_check_mark: 5 packages built:

- qdelay
- sg-323
- zlcompressor
- zlequalizer
- zlsplitter

---

Error logs: `aarch64-darwin`

dexed
<pre>      |       ^
/nix/store/5mhwf4lq5sjl102jk850i6a18al4x0jp-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__memory/unique_ptr.h:262:71: note: in instantiation of member function &#x27;std::unique_ptr&lt;NSAccessibilityElement&lt;NSAccessibility&gt;, juce::AccessibleObjCClassDeleter&gt;::reset&#x27; requested here
  262 |   _LIBCPP_HIDE_FROM_ABI _LIBCPP_CONSTEXPR_SINCE_CXX23 ~unique_ptr() { reset(); }
      |                                                                       ^
/nix/build/nix-19343-2537091167/source/libs/JUCE/modules/juce_gui_basics/native/accessibility/juce_Accessibility_mac.mm:38:14: note: in instantiation of member function &#x27;std::unique_ptr&lt;NSAccessibilityElement&lt;NSAccessibility&gt;, juce::AccessibleObjCClassDeleter&gt;::~unique_ptr&#x27; requested here
   38 |     explicit AccessibilityNativeImpl (AccessibilityHandler&amp; handler)
      |              ^
/nix/build/nix-19343-2537091167/source/libs/JUCE/modules/juce_gui_basics/native/accessibility/juce_Accessibility_mac.mm:27:13: note: &#x27;juceFreeAccessibilityPlatformSpecificData&#x27; has been marked as being introduced in macOS 10.10 here, but the deployment target is macOS 10.9.0
   27 | static void juceFreeAccessibilityPlatformSpecificData (NSAccessibilityElement&lt;NSAccessibility&gt;*)  {}
      |             ^
/nix/build/nix-19343-2537091167/source/libs/JUCE/modules/juce_gui_basics/native/accessibility/juce_AccessibilitySharedCode_mac.mm:35:9: note: enclose &#x27;juceFreeAccessibilityPlatformSpecificData&#x27; in an @available check to silence this warning
   35 |         juceFreeAccessibilityPlatformSpecificData (element);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[ 55%] Building CXX object Source/CMakeFiles/Dexed.dir/__/libs/JUCE/modules/juce_events/juce_events.mm.o
[ 56%] Building CXX object Source/CMakeFiles/Dexed.dir/__/libs/JUCE/modules/juce_core/juce_core.mm.o
1 error generated.
make[2]: *** [Source/CMakeFiles/Dexed.dir/build.make:559: Source/CMakeFiles/Dexed.dir/__/libs/JUCE/modules/juce_gui_basics/juce_gui_basics.mm.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:497: Source/CMakeFiles/Dexed.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

fire
<pre>	25  libFire.so                          0x0000000104ff8c18 _ZNK4juce10lv2_client13RecallFeature8doRecallMUlPKcE_clES4_ + 260
	26  libFire.so                          0x0000000104ff8ac0 _ZN4juce10lv2_client13RecallFeature8doRecallMUlPKcE_8__invokeES4_ + 40
	27  juce_lv2_helper                     0x0000000104537ca0 main + 188
	28  dyld                                0x00000001981dab98 start + 6076
)
libc++abi: terminating due to uncaught exception of type NSException
make[2]: *** [CMakeFiles/Fire_LV2.dir/build.make:265: Fire_artefacts/Release/LV2/Fire.lv2/libFire.so] Abort trap: 6
make[2]: *** Deleting file &#x27;Fire_artefacts/Release/LV2/Fire.lv2/libFire.so&#x27;
make[1]: *** [CMakeFiles/Makefile2:387: CMakeFiles/Fire_LV2.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[100%] Built target Fire_CLAP
warning: unhandled Platform key FamilyDisplayName
error: tool &#x27;codesign&#x27; not found
-- Replacing invalid signature with ad-hoc signature
warning: unhandled Platform key FamilyDisplayName
error: tool &#x27;codesign&#x27; not found
removing moduleinfo.json
creating /nix/build/nix-19343-2537091168/source/build/Fire_artefacts/Release/VST3/Fire.vst3
[100%] Built target Fire_VST3
make: *** [Makefile:146: all] Error 2</pre>
