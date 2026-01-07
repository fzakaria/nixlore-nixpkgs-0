From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: juce_recommended_lto_flags -> ffat-lto-objects
Date: Wed, 07 Jan 2026 02:29:20 +0000
Message-ID: <477589.c3717083407@nixpkgs.nixlore.dev>
In-Reply-To: <477589@nixpkgs.nixlore.dev>
References: <477589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477589#issuecomment-3717083407
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477589`
Commit: [`30b87dd66964b2b7876de346350e7bcad409d147`](https://github.com/NixOS/nixpkgs/commit/30b87dd66964b2b7876de346350e7bcad409d147) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30b87dd66964b2b7876de346350e7bcad409d147..pull/477589/head))
Merge: [`3389fb0977649e19fd67766260ac721e97b24343`](https://github.com/NixOS/nixpkgs/commit/3389fb0977649e19fd67766260ac721e97b24343)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/20766573794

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
/nix/build/nix-33328-250233649/source/libs/JUCE/modules/juce_gui_basics/native/accessibility/juce_Accessibility_mac.mm:38:14: note: in instantiation of member function &#x27;std::unique_ptr&lt;NSAccessibilityElement&lt;NSAccessibility&gt;, juce::AccessibleObjCClassDeleter&gt;::~unique_ptr&#x27; requested here
   38 |     explicit AccessibilityNativeImpl (AccessibilityHandler&amp; handler)
      |              ^
/nix/build/nix-33328-250233649/source/libs/JUCE/modules/juce_gui_basics/native/accessibility/juce_Accessibility_mac.mm:27:13: note: &#x27;juceFreeAccessibilityPlatformSpecificData&#x27; has been marked as being introduced in macOS 10.10 here, but the deployment target is macOS 10.9.0
   27 | static void juceFreeAccessibilityPlatformSpecificData (NSAccessibilityElement&lt;NSAccessibility&gt;*)  {}
      |             ^
/nix/build/nix-33328-250233649/source/libs/JUCE/modules/juce_gui_basics/native/accessibility/juce_AccessibilitySharedCode_mac.mm:35:9: note: enclose &#x27;juceFreeAccessibilityPlatformSpecificData&#x27; in an @available check to silence this warning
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
creating /nix/build/nix-33328-250233650/source/build/Fire_artefacts/Release/VST3/Fire.vst3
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
/nix/build/nix-6213-2899467576/source/libs/JUCE/modules/juce_gui_basics/native/accessibility/juce_Accessibility_mac.mm:38:14: note: in instantiation of member function &#x27;std::unique_ptr&lt;NSAccessibilityElement&lt;NSAccessibility&gt;, juce::AccessibleObjCClassDeleter&gt;::~unique_ptr&#x27; requested here
   38 |     explicit AccessibilityNativeImpl (AccessibilityHandler&amp; handler)
      |              ^
/nix/build/nix-6213-2899467576/source/libs/JUCE/modules/juce_gui_basics/native/accessibility/juce_Accessibility_mac.mm:27:13: note: &#x27;juceFreeAccessibilityPlatformSpecificData&#x27; has been marked as being introduced in macOS 10.10 here, but the deployment target is macOS 10.9.0
   27 | static void juceFreeAccessibilityPlatformSpecificData (NSAccessibilityElement&lt;NSAccessibility&gt;*)  {}
      |             ^
/nix/build/nix-6213-2899467576/source/libs/JUCE/modules/juce_gui_basics/native/accessibility/juce_AccessibilitySharedCode_mac.mm:35:9: note: enclose &#x27;juceFreeAccessibilityPlatformSpecificData&#x27; in an @available check to silence this warning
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
<pre>ld: warning: object file (/nix/store/2cmn7azxqlji4m37hl0j0wkhc32k0rbx-catch2-3.11.0/lib/libCatch2.a(catch_xmlwriter.cpp.o)) was built for newer macOS version (14.0) than being linked (11.0)
ld: warning: object file (/nix/store/2cmn7azxqlji4m37hl0j0wkhc32k0rbx-catch2-3.11.0/lib/libCatch2.a(catch_matchers.cpp.o)) was built for newer macOS version (14.0) than being linked (11.0)
ld: warning: object file (/nix/store/2cmn7azxqlji4m37hl0j0wkhc32k0rbx-catch2-3.11.0/lib/libCatch2.a(catch_matchers_container_properties.cpp.o)) was built for newer macOS version (14.0) than being linked (11.0)
ld: warning: object file (/nix/store/2cmn7azxqlji4m37hl0j0wkhc32k0rbx-catch2-3.11.0/lib/libCatch2.a(catch_matchers_exception.cpp.o)) was built for newer macOS version (14.0) than being linked (11.0)
ld: warning: object file (/nix/store/2cmn7azxqlji4m37hl0j0wkhc32k0rbx-catch2-3.11.0/lib/libCatch2.a(catch_matchers_floating_point.cpp.o)) was built for newer macOS version (14.0) than being linked (11.0)
ld: warning: object file (/nix/store/2cmn7azxqlji4m37hl0j0wkhc32k0rbx-catch2-3.11.0/lib/libCatch2.a(catch_matchers_predicate.cpp.o)) was built for newer macOS version (14.0) than being linked (11.0)
ld: warning: object file (/nix/store/2cmn7azxqlji4m37hl0j0wkhc32k0rbx-catch2-3.11.0/lib/libCatch2.a(catch_matchers_quantifiers.cpp.o)) was built for newer macOS version (14.0) than being linked (11.0)
ld: warning: object file (/nix/store/2cmn7azxqlji4m37hl0j0wkhc32k0rbx-catch2-3.11.0/lib/libCatch2.a(catch_matchers_string.cpp.o)) was built for newer macOS version (14.0) than being linked (11.0)
ld: warning: object file (/nix/store/2cmn7azxqlji4m37hl0j0wkhc32k0rbx-catch2-3.11.0/lib/libCatch2.a(catch_matchers_templated.cpp.o)) was built for newer macOS version (14.0) than being linked (11.0)
ld: warning: object file (/nix/store/2cmn7azxqlji4m37hl0j0wkhc32k0rbx-catch2-3.11.0/lib/libCatch2.a(catch_matchers_impl.cpp.o)) was built for newer macOS version (14.0) than being linked (11.0)
warning: unhandled Platform key FamilyDisplayName
error: tool &#x27;codesign&#x27; not found
-- Replacing invalid signature with ad-hoc signature
warning: unhandled Platform key FamilyDisplayName
error: tool &#x27;codesign&#x27; not found
removing moduleinfo.json
creating /nix/build/nix-6213-2899467577/source/build/Fire_artefacts/Release/VST3/Fire.vst3
[ 99%] Built target Fire_VST3
[ 99%] Built target Benchmarks
make: *** [Makefile:146: all] Error 2</pre>
