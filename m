From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bino3d: 2.5 -> 2.6, fix build, move to by-name
Date: Sun, 25 Jan 2026 23:38:56 +0000
Message-ID: <476484.c3797407647@nixpkgs.nixlore.dev>
In-Reply-To: <476484@nixpkgs.nixlore.dev>
References: <476484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476484#issuecomment-3797407647
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, it's in a better state than it was before, but it doesn't quite work for me.
The GUI opens but nothing is rendered, and there are a few errors in it's logs:

```console
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
[2026-01-26 00:36:23.076] [MANGOHUD] [warning] [gpu_fdinfo.cpp:419] Intel i915 gt dir: failed to open /sys/bus/pci/devices/0000:00:02.0/drm/card1/gt/gt0/throttle_reason_status
[2026-01-26 00:36:23.093] [MANGOHUD] [error] [nvidia.cpp:34] Nvidia module initialization failed: Driver/library version mismatch
Bino: Qt warning: QRhiGles2: Failed to create temporary context
Bino: Qt warning: QRhiGles2: Failed to create context
Bino: Qt warning: Failed to create QRhi for QBackingStoreRhiSupport
Bino: Qt warning: QOpenGLWidget: Failed to create context
Bino: Qt warning: QOpenGLWidget: Failed to create context
```
Edit: most likely it's an issue on my end, will try again soon.
