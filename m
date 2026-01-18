From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore-evolution: init at 3.7.0
Date: Sun, 18 Jan 2026 01:14:48 +0000
Message-ID: <478650.c3764560601@nixpkgs.nixlore.dev>
In-Reply-To: <478650@nixpkgs.nixlore.dev>
References: <478650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478650#issuecomment-3764560601
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478650`
Commit: `f4dd43a01e3344aaed62baa94ecaf33f3c1291d6`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- musescore-evolution

---

Error logs: `aarch64-darwin`

musescore-evolution
<pre>   25 | void CocoaBridge::observeDarkModeSwitches(std::function&lt;void()&gt; f)
      |                                           ~~~~~^
/nix/var/nix/builds/nix-build-musescore-evolution-3.7.0-unstable-20260112.drv-0/b/source/mscore/macos/cocoabridge.mm:64:39: error: unknown type name &#x27;QString&#x27;; did you mean &#x27;NSString&#x27;?
   64 | void CocoaBridge::addRecentFile(const QString&amp; path)
      |                                       ^~~~~~~
      |                                       NSString
/nix/store/1b9inc48934yzc0m2w8j9sbva9svqhfy-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextAlternatives.h:17:8: note: &#x27;NSString&#x27; declared here
   17 | @class NSString;
      |        ^
/nix/var/nix/builds/nix-build-musescore-evolution-3.7.0-unstable-20260112.drv-0/b/source/mscore/macos/cocoabridge.mm:64:19: error: out-of-line definition of &#x27;addRecentFile&#x27; does not match any declaration in &#x27;CocoaBridge&#x27;
   64 | void CocoaBridge::addRecentFile(const QString&amp; path)
      |                   ^~~~~~~~~~~~~
/nix/var/nix/builds/nix-build-musescore-evolution-3.7.0-unstable-20260112.drv-0/b/source/mscore/macos/cocoabridge.h:23:7: note: CocoaBridge defined here
   23 | class CocoaBridge {
      |       ^~~~~~~~~~~
/nix/var/nix/builds/nix-build-musescore-evolution-3.7.0-unstable-20260112.drv-0/b/source/mscore/macos/cocoabridge.mm:66:107: error: &#x27;NSString&#x27; does not have a member named &#x27;toNSString&#x27;
   66 |     [[NSDocumentController sharedDocumentController] noteNewRecentDocumentURL:[NSURL fileURLWithPath:path.toNSString()]];
      |                                                                                                      ~~~~ ^
6 errors generated.
ninja: build stopped: subcommand failed.</pre>
