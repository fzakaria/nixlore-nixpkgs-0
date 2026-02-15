From: "adamgrav" <adamgrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine: build from source (v1.1.4)
Date: Sun, 15 Feb 2026 14:40:32 +0000
Message-ID: <490685.c3904574483@nixpkgs.nixlore.dev>
In-Reply-To: <490685@nixpkgs.nixlore.dev>
References: <490685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490685#issuecomment-3904574483
X-GitHub-Login: adamgrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490685`
Commit: [`c3d2b25058668d9f08aa35c515a587015ebe9aae`](https://github.com/NixOS/nixpkgs/commit/c3d2b25058668d9f08aa35c515a587015ebe9aae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c3d2b25058668d9f08aa35c515a587015ebe9aae..pull/490685/head))
Merge: [`f6f9c6a66301f9281d229783bc60d2eefcac8153`](https://github.com/NixOS/nixpkgs/commit/f6f9c6a66301f9281d229783bc60d2eefcac8153)

Logs: https://github.com/ollybeck/nixpkgs-review-gha/actions/runs/22037431138

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- caffeine

---

Error logs: `x86_64-darwin`

caffeine
<pre>      | ^
LCMenuIconView.m:96:11: warning: &#x27;setNeedsDisplay&#x27; is deprecated: first deprecated in macOS 10.14 - Set the needsDisplay property to YES instead [-Wdeprecated-declarations]
   96 |     [self setNeedsDisplay];
      |           ^
/nix/store/cf6xbxhnbpp8wxv41p8zgfsj3abbcsv3-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSControl.h:134:1: note: &#x27;setNeedsDisplay&#x27; has been explicitly marked deprecated here
  134 | - (void)setNeedsDisplay API_DEPRECATED(&quot;Set the needsDisplay property to YES instead&quot;, macos(10.0,10.14));
      | ^
LCMenuIconView.m:109:45: warning: &#x27;view&#x27; is deprecated: first deprecated in macOS 10.14 - Use the standard button property instead [-Wdeprecated-declarations]
  109 |             NSAppearance *appearance = item.view.effectiveAppearance;
      |                                             ^
/nix/store/cf6xbxhnbpp8wxv41p8zgfsj3abbcsv3-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusItem.h:87:38: note: &#x27;view&#x27; has been explicitly marked deprecated here
   87 | @property (nullable, strong) NSView *view API_DEPRECATED(&quot;Use the standard button property instead&quot;, macos(10.0,10.14));
      |                                      ^
LCMenuIconView.m:124:11: warning: &#x27;setNeedsDisplay&#x27; is deprecated: first deprecated in macOS 10.14 - Set the needsDisplay property to YES instead [-Wdeprecated-declarations]
  124 |     [self setNeedsDisplay];
      |           ^
/nix/store/cf6xbxhnbpp8wxv41p8zgfsj3abbcsv3-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSControl.h:134:1: note: &#x27;setNeedsDisplay&#x27; has been explicitly marked deprecated here
  134 | - (void)setNeedsDisplay API_DEPRECATED(&quot;Set the needsDisplay property to YES instead&quot;, macos(10.0,10.14));
      | ^
12 warnings generated.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- caffeine
