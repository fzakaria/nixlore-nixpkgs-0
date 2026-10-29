From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] gst_all_1.gst-devtools: add missing zstd dependency
Date: Thu, 29 Oct 2026 19:35:47 +0000
Message-ID: <580597.r5703860579@nixpkgs.nixlore.dev>
In-Reply-To: <580597@nixpkgs.nixlore.dev>
References: <580597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580597#pullrequestreview-5703860579
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

not a gstreamer knower, but lgtm on x86_64-linux.

ref: https://gitlab.freedesktop.org/gstreamer/gstreamer/-/blob/1.28.8/subprojects/gst-devtools/dots-viewer/Cargo.lock#L2377

```console
$ ldd /nix/store/zyn4647p82s9z794yym661dliq3w3ydq-gst-devtools-1.28.8/bin/gst-dots-viewer
        linux-vdso.so.1 (0x000076b1e1c6d000)
        libzstd.so.1 => /nix/store/j0994n5mhwz6lnyhk4j82l2cnv1xjv29-zstd-1.5.7/lib/libzstd.so.1 (0x000076b1e1329000)
        libgcc_s.so.1 => /nix/store/sh8nra7vqacwyz5pvl1zvz7drdh22dcj-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x000076b1e1c37000)
        libm.so.6 => /nix/store/hwg0j3rig76jm1702hgrbn73wgn83ldn-glibc-2.44-57/lib/libm.so.6 (0x000076b1e1208000)
        libc.so.6 => /nix/store/hwg0j3rig76jm1702hgrbn73wgn83ldn-glibc-2.44-57/lib/libc.so.6 (0x000076b1e0e00000)
        /nix/store/hwg0j3rig76jm1702hgrbn73wgn83ldn-glibc-2.44-57/lib/ld-linux-x86-64.so.2 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x000076b1e1c6f000)
```

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
