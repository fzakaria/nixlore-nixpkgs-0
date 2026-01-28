From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Wed, 28 Jan 2026 12:40:53 +0000
Message-ID: <483099.c3811088473@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#issuecomment-3811088473
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could not reproduce the build error you had @pjones : I can build and run from this PR

---

I tested on nixos-25.11 and wayland (niri), does it depend on running on nixos-unstable ?

I have another issue: the menus don’t show. For instance when right-clicking, there is no text showing, only an empty rectangle:

https://github.com/user-attachments/assets/0443b556-f2b3-4889-b884-5b296958c1af

same for other menus (the new document), only an empty rectangle shows

https://github.com/user-attachments/assets/107ec9e7-29f8-40b4-aaec-0bdcf947a2b7

And the buttons and text in the menu bar are missing.

Below is the error log I have. I’m not sure it is related.

Error log
```
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=0.241854) [GFX1-]: glxtest: libpci missing
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=0.241854) |[1][GFX1-]: glxtest: libEGL missing (t=0.241854) [GFX1-]: glxtest: libEGL missing
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=0.241854) |[1][GFX1-]: glxtest: libEGL missing (t=0.241854) |[2][GFX1-]: glxtest: EGL test failed (t=0.241854) [GFX1-]: glxtest: EGL test failed
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=0.241854) |[1][GFX1-]: glxtest: libEGL missing (t=0.241854) |[2][GFX1-]: glxtest: EGL test failed (t=0.241854) |[3][GFX1-]: No GPUs detected via PCI
 (t=0.241854) [GFX1-]: No GPUs detected via PCI

Missing chrome or resource URL: chrome://zotero/skin/16/white/loading.svg
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=0.241854) |[1][GFX1-]: glxtest: libEGL missing (t=0.241854) |[2][GFX1-]: glxtest: EGL test failed (t=0.241854) |[3][GFX1-]: No GPUs detected via PCI
 (t=0.241854) |[4][GFX1-]: RenderCompositorSWGL failed mapping default framebuffer, no dt (t=31.1589) [GFX1-]: RenderCompositorSWGL failed mapping default framebuffer, no dt
 ```
