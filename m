From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland2: init at 1.0.1
Date: Thu, 12 Mar 2026 16:48:17 +0000
Message-ID: <497342.c4048306946@nixpkgs.nixlore.dev>
In-Reply-To: <497342@nixpkgs.nixlore.dev>
References: <497342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497342#issuecomment-4048306946
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I have verified the output of symlinkJoin and tested it on my system.
Versions below 595:
```console
/nix/store/pbpr2548mcz2da4zw96yfzawzl7fym8m-nvidia-egl-external-platforms/share/egl/egl_external_platform.d
├── 79_nvidia_xcb.json -> /nix/store/7kk5sxpizs3w8l5zv31wzana8w582dip-egl-x11-1.0.5/share/egl/egl_external_platform.d/20_nvidia_xcb.json
├── 79_nvidia_xlib.json -> /nix/store/7kk5sxpizs3w8l5zv31wzana8w582dip-egl-x11-1.0.5/share/egl/egl_external_platform.d/20_nvidia_xlib.json
├── 84_nvidia_gbm.json -> /nix/store/i1cr4518l60fdwkm7a8bj5gy4hvmi77f-egl-gbm-1.1.3/share/egl/egl_external_platform.d/15_nvidia_gbm.json
├── 89_nvidia_wayland.json -> /nix/store/lq02xhpgqiwn0rh1aq5igf9malhfn3jq-egl-wayland-1.1.21/share/egl/egl_external_platform.d/10_nvidia_wayland.json
└── 90_nvidia_wayland2.json -> /nix/store/aqwdas6b9av2mz988yvk7z91yi8q2xmz-egl-wayland2-1.0.1/share/egl/egl_external_platform.d/09_nvidia_wayland2.json
```
Version 595:
```console
/nix/store/k4zijxka7lsnq9m6iv157qz0mgj4jnxh-nvidia-egl-external-platforms/share/egl/egl_external_platform.d
├── 09_nvidia_wayland2.json -> /nix/store/aqwdas6b9av2mz988yvk7z91yi8q2xmz-egl-wayland2-1.0.1/share/egl/egl_external_platform.d/09_nvidia_wayland2.json
├── 10_nvidia_wayland.json -> /nix/store/lq02xhpgqiwn0rh1aq5igf9malhfn3jq-egl-wayland-1.1.21/share/egl/egl_external_platform.d/10_nvidia_wayland.json
├── 15_nvidia_gbm.json -> /nix/store/i1cr4518l60fdwkm7a8bj5gy4hvmi77f-egl-gbm-1.1.3/share/egl/egl_external_platform.d/15_nvidia_gbm.json
├── 20_nvidia_xcb.json -> /nix/store/7kk5sxpizs3w8l5zv31wzana8w582dip-egl-x11-1.0.5/share/egl/egl_external_platform.d/20_nvidia_xcb.json
└── 20_nvidia_xlib.json -> /nix/store/7kk5sxpizs3w8l5zv31wzana8w582dip-egl-x11-1.0.5/share/egl/egl_external_platform.d/20_nvidia_xlib.json
```
