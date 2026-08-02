From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcava: 0.10.7 -> 1.0.0
Date: Sun, 02 Aug 2026 11:29:43 +0000
Message-ID: <545619.c5157532447@nixpkgs.nixlore.dev>
In-Reply-To: <545619@nixpkgs.nixlore.dev>
References: <545619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545619#issuecomment-5157532447
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545619`
Commit: `c67f5063bec404eddd396e9185c059b324eac3b6`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- astal.cava
- libcava

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- astal.cava
- libcava

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- libcava

---

libcava
<pre>../input/coreaudio_tap.m:277:9: error: &#x27;AudioHardwareDestroyProcessTap&#x27; is only available on macOS 14.2 or newer [-Werror,-Wunguarded-availability-new]
  277 |         AudioHardwareDestroyProcessTap(state-&gt;tap_id);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/vhgvw78l3ziv7kgrbnrfbb8j37112bxk-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareTapping.h:54:1: note: &#x27;AudioHardwareDestroyProcessTap&#x27; has been marked as being introduced in macOS 14.2 here, but the deployment target is macOS 14.0.0
   54 | AudioHardwareDestroyProcessTap(AudioObjectID inTapID)                                       API_AVAILABLE(macos(14.2)) API_UNAVAILABLE(ios, watchos, tvos);
      | ^
../input/coreaudio_tap.m:277:9: note: enclose &#x27;AudioHardwareDestroyProcessTap&#x27; in an @available check to silence this warning
  277 |         AudioHardwareDestroyProcessTap(state-&gt;tap_id);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../input/coreaudio_tap.m:312:27: error: &#x27;AudioHardwareCreateProcessTap&#x27; is only available on macOS 14.2 or newer [-Werror,-Wunguarded-availability-new]
  312 |         OSStatus status = AudioHardwareCreateProcessTap(tap, &amp;state.tap_id);
      |                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/vhgvw78l3ziv7kgrbnrfbb8j37112bxk-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareTapping.h:43:1: note: &#x27;AudioHardwareCreateProcessTap&#x27; has been marked as being introduced in macOS 14.2 here, but the deployment target is macOS 14.0.0
   43 | AudioHardwareCreateProcessTap(CATapDescription* inDescription,
      | ^
../input/coreaudio_tap.m:312:27: note: enclose &#x27;AudioHardwareCreateProcessTap&#x27; in an @available check to silence this warning
  312 |         OSStatus status = AudioHardwareCreateProcessTap(tap, &amp;state.tap_id);
      |                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 warning and 2 errors generated.
ninja: build stopped: subcommand failed.</pre>
