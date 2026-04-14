From: "ChemicalCarnivore" <ChemicalCarnivore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre: ebook-viewer and editor do not work
Date: Tue, 14 Apr 2026 08:22:55 +0000
Message-ID: <509646.c4242335495@nixpkgs.nixlore.dev>
In-Reply-To: <509646@nixpkgs.nixlore.dev>
References: <509646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509646#issuecomment-4242335495
X-GitHub-Login: ChemicalCarnivore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, thanks for making this issue. If possible, can you give me more details of your current environment? What desktop environment, and whether it's wayland or x11, what the current setup is? Just to give me more of an idea. I don't have any nvidia hardware, so if that is the problem I'm not sure how much I can help, but I'll see what I can do.

Doesn't sound good if it's just me. Much appreciate you taking a look regardless. If there's anything else I can do to narrow it down please let me know. I am on dankmaterialshell / niri / wayland. I can't actually exit this process in the terminal with ctrl-C either, I have to close the whole terminal, it just hangs.

```
> QT_LOGGING_RULES="qt.webenginecontext=true;qt.webengine.compositor=true" \
QTWEBENGINE_CHROMIUM_FLAGS="--enable-logging --log-level=0" \
calibre-debug -w -- ebook.epub
QPA platform: wayland
devicePixelRatio: 2.0
logicalDpi: 96.0 x 96.0
physicalDpi: 86.69866666666667 x 86.06117647058822
ApplicationPaletteChange event ignored
Using calibre Qt style: True
Note 'webEngineArgs' are overridden by QTWEBENGINE_CHROMIUM_FLAGS
qt.webenginecontext:
Chromium GL Backend: disabled
Chromium ANGLE Backend: disabled
Chromium Vulkan Backend: disabled

QSG RHI Backend: OpenGL
QSG RHI Backend Supported: yes
QSG RHI Device: NVIDIA Corporation NVIDIA GeForce RTX 3080/PCIe/SSE2 OpenGL ES 3.2 NVIDIA 595.58.03
QSG RHI GPU Vendor: Nvidia

Using GLX: no
Using EGL: yes
Using GBM: no
Using Shared GL: yes

Init Parameters:
 *  application-name calibre
 *  browser-subprocess-path /nix/store/g2dbzw07mbgsnf37qjaizffl5bayjm4g-qtwebengine-6.10.2/libexec/QtWebEngineProcess
 *  disable-blink-features WebOTP
 *  disable-features EyeDropper,BackgroundFetch,InstalledApp,WebOTP,WebPayments,WebUSB,StandardCompliantNonSpecialSchemeURLParsing,AcceleratedVideoDecoder
 *  disable-gpu
 *  disable-gpu-memory-buffer-video-frames
 *  disable-setuid-sandbox
 *  disable-speech-api
 *  enable-features NetworkServiceInProcess2,TracingServiceInProcess
 *  in-process-gpu
 *  touch-events auto
 *  use-gl disabled
```
