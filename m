From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: build from source
Date: Wed, 08 Apr 2026 10:38:15 +0000
Message-ID: <506430.c4205635889@nixpkgs.nixlore.dev>
In-Reply-To: <506430@nixpkgs.nixlore.dev>
References: <506430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506430#issuecomment-4205635889
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506430`
Commit: [`6f8698f5998975d6d991b34e90926b605f592be9`](https://github.com/NixOS/nixpkgs/commit/6f8698f5998975d6d991b34e90926b605f592be9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f8698f5998975d6d991b34e90926b605f592be9..pull/506430/head))
Merge: [`64eec9165dad8f908d93b849a731e5da8c78b7de`](https://github.com/NixOS/nixpkgs/commit/64eec9165dad8f908d93b849a731e5da8c78b7de)

Logs: https://github.com/FlameFlag/nixpkgs-review-gha/actions/runs/24130869543

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- itsycal

---

Error logs: `x86_64-darwin`

itsycal
<pre>   18 | FOUNDATION_EXPORT NSValueTransformerName const NSKeyedUnarchiveFromDataTransformerName  API_DEPRECATED_WITH_REPLACEMENT(&quot;NSSecureUnarchiveFromDataTransformerName&quot;, macos(10.3, 10.14), ios(3.0, 12.0), watchos(2.0, 5.0), tvos(9.0, 12.0));
      |                                                ^
1 warning generated.
/nix/store/sia5ravv2z5kbriy6mxvrf8kpskb8pzw-source/Framework/User Defaults Storage/MASShortcutBinder.m:19:68: warning: &#x27;NSKeyedUnarchiveFromDataTransformerName&#x27; is deprecated: first deprecated in macOS 10.14 [-Wdeprecated-declarations]
   19 |     [self setBindingOptions:@{NSValueTransformerNameBindingOption: NSKeyedUnarchiveFromDataTransformerName}];
      |                                                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                                    NSSecureUnarchiveFromDataTransformerName
/nix/store/4dlf3659knm8b3qh55nb05fkkzvbdqd2-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSValueTransformer.h:18:48: note: &#x27;NSKeyedUnarchiveFromDataTransformerName&#x27; has been explicitly marked deprecated here
   18 | FOUNDATION_EXPORT NSValueTransformerName const NSKeyedUnarchiveFromDataTransformerName  API_DEPRECATED_WITH_REPLACEMENT(&quot;NSSecureUnarchiveFromDataTransformerName&quot;, macos(10.3, 10.14), ios(3.0, 12.0), watchos(2.0, 5.0), tvos(9.0, 12.0));
      |                                                ^
1 warning generated.
error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/1T8J7KADM71J5/ObjectiveC-2ZUKLPOFBZ1YS.pcm&#x27;: &#x27;No such file or directory&#x27;
In file included from Itsycal/AgendaViewController.m:9:
Itsycal/Itsycal.h:9:9: fatal error: could not build module &#x27;ObjectiveC&#x27;
    9 | #import &lt;objc/runtime.h&gt;
      |  ~~~~~~~^
error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/1T8J7KADM71J5/Cocoa-33ZSFQTXD9CKS.pcm&#x27;: &#x27;No such file or directory&#x27;
error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/1T8J7KADM71J5/Foundation-3JLKLI9ZJRNDV.pcm&#x27;: &#x27;No such file or directory&#x27;
error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/1T8J7KADM71J5/EventKit-2D9J5OVXFICMR.pcm&#x27;: &#x27;No such file or directory&#x27;
5 errors generated.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- itsycal

---

Error logs: `aarch64-darwin`

itsycal
<pre>   18 | FOUNDATION_EXPORT NSValueTransformerName const NSKeyedUnarchiveFromDataTransformerName  API_DEPRECATED_WITH_REPLACEMENT(&quot;NSSecureUnarchiveFromDataTransformerName&quot;, macos(10.3, 10.14), ios(3.0, 12.0), watchos(2.0, 5.0), tvos(9.0, 12.0));
      |                                                ^
1 warning generated.
/nix/store/sia5ravv2z5kbriy6mxvrf8kpskb8pzw-source/Framework/User Defaults Storage/MASShortcutBinder.m:19:68: warning: &#x27;NSKeyedUnarchiveFromDataTransformerName&#x27; is deprecated: first deprecated in macOS 10.14 [-Wdeprecated-declarations]
   19 |     [self setBindingOptions:@{NSValueTransformerNameBindingOption: NSKeyedUnarchiveFromDataTransformerName}];
      |                                                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                                    NSSecureUnarchiveFromDataTransformerName
/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSValueTransformer.h:18:48: note: &#x27;NSKeyedUnarchiveFromDataTransformerName&#x27; has been explicitly marked deprecated here
   18 | FOUNDATION_EXPORT NSValueTransformerName const NSKeyedUnarchiveFromDataTransformerName  API_DEPRECATED_WITH_REPLACEMENT(&quot;NSSecureUnarchiveFromDataTransformerName&quot;, macos(10.3, 10.14), ios(3.0, 12.0), watchos(2.0, 5.0), tvos(9.0, 12.0));
      |                                                ^
1 warning generated.
error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/35JRLR8UNKD45/ObjectiveC-27LEFEB0FUCB.pcm&#x27;: &#x27;No such file or directory&#x27;
In file included from Itsycal/AgendaViewController.m:9:
Itsycal/Itsycal.h:9:9: fatal error: could not build module &#x27;ObjectiveC&#x27;
    9 | #import &lt;objc/runtime.h&gt;
      |  ~~~~~~~^
error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/35JRLR8UNKD45/Cocoa-2ZF2BKSRCTUO6.pcm&#x27;: &#x27;No such file or directory&#x27;
error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/35JRLR8UNKD45/Foundation-3RVXCON1IKJGS.pcm&#x27;: &#x27;No such file or directory&#x27;
error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/35JRLR8UNKD45/EventKit-1D77FMIVO0ILS.pcm&#x27;: &#x27;No such file or directory&#x27;
5 errors generated.</pre>
