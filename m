From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.ly: adapt test to new user selection login
Date: Sat, 08 Nov 2025 15:43:59 +0000
Message-ID: <455191.c3506654629@nixpkgs.nixlore.dev>
In-Reply-To: <455191@nixpkgs.nixlore.dev>
References: <455191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455191#issuecomment-3506654629
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this on `x86_64-linux` and both the Wayland and X variants appear to work, Sway however complains about the lack of hardware rendering:

```
machineNoX11 # [   39.108042] xsession[978]: 00:00:00.366 [ERROR] [wlr] [render/egl.c:334] Software rendering detected, please use the WLR_RENDERER_ALLOW_SOFTWARE environment variable to proceed
machineNoX11 # [   39.110573] xsession[978]: 00:00:00.369 [ERROR] [wlr] [render/egl.c:611] Failed to initialize EGL context
machineNoX11 # [   39.112389] xsession[978]: 00:00:00.369 [ERROR] [wlr] [render/gles2/renderer.c:499] Could not initialize EGL
machineNoX11 # [   39.346539] xsession[978]: 00:00:00.605 [ERROR] [wlr] [render/vulkan/renderer.c:2516] Could not match drm and vulkan device
```

A screenshot is created successfully nonetheless.
