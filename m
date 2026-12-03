From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] librewolf-unwrapped: 161.0-1 -> 161.0.1-1
Date: Thu, 03 Dec 2026 10:58:47 +0000
Message-ID: <597012.c7376043520@nixpkgs.nixlore.dev>
In-Reply-To: <597012@nixpkgs.nixlore.dev>
References: <597012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597012#issuecomment-7376043520
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 597012`
Commit: `7173ab0d85a2b74b96b7cbe0a68ef06c7855680b`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- librewolf-unwrapped

---

librewolf-unwrapped
<pre> 0:40.80(B make: Leaving directory &#x27;/build/source/librewolf-161.0.1-1/objdir&#x27;(B(B
 0:40.90(B Created package: /build/source/librewolf-161.0.1-1/objdir/dist/librewolf-161.0.1-1.en-US.linux-x86_64.tar.xz(B(B
Running &quot;pip check&quot; to verify compatibility between the system Python and the &quot;mach&quot; site.
Running &quot;pip check&quot; to verify compatibility between the system Python and the &quot;common&quot; site.
started SP3 server on port 8000

Fontconfig error: No writable cache directories
	/build/.cache/fontconfig
	/var/cache/fontconfig
[ERROR lockstore_ffi] Lockstore error: Key not found: DEK not found for dek_name: httpcache
[ERROR lockstore_ffi] Lockstore error: Key not found: DEK not found for dek_name: httpcache
[Parent 39091, Main Thread] WARNING: Failed to create DBus proxy for org.a11y.Bus: Cannot spawn a message bus without a machine-id: Unable to load /nix/store/72hvf71q0vfmbyms50qgf59cnzabawm9-glib-2.90.1/var/lib/dbus/machine-id or /etc/machine-id: Failed to open file “/nix/store/72hvf71q0vfmbyms50qgf59cnzabawm9-glib-2.90.1/var/lib/dbus/machine-id”: No such file or directory
: &#x27;glib warning&#x27;, file toolkit/xre/nsSigHandlers.cpp:244

** (librewolf:39091): WARNING **: 10:58:33.213: Failed to create DBus proxy for org.a11y.Bus: Cannot spawn a message bus without a machine-id: Unable to load /nix/store/72hvf71q0vfmbyms50qgf59cnzabawm9-glib-2.90.1/var/lib/dbus/machine-id or /etc/machine-id: Failed to open file “/nix/store/72hvf71q0vfmbyms50qgf59cnzabawm9-glib-2.90.1/var/lib/dbus/machine-id”: No such file or directory

Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.865066) [GFX1-]: Failed GL context creation for WebRender: 0
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.865066) |[1][GFX1-]: Failed to connect WebRenderBridgeChild. isParent=true (t=0.865066) [GFX1-]: Failed to connect WebRenderBridgeChild. isParent=true
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.865066) |[1][GFX1-]: Failed to connect WebRenderBridgeChild. isParent=true (t=0.865066) |[2][GFX1-]: Fallback WR to SW-WR (t=0.865066) [GFX1-]: Fallback WR to SW-WR
Firefox exited with code -11 during profile initialization</pre>
