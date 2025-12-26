From: "Ruahh" <Ruahh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: siril: fails to launch on x86_64
Date: Fri, 26 Dec 2025 14:49:09 +0000
Message-ID: <474239.c3692968242@nixpkgs.nixlore.dev>
In-Reply-To: <474239@nixpkgs.nixlore.dev>
References: <474239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474239#issuecomment-3692968242
X-GitHub-Login: Ruahh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have tried deleting it's config, same result:

```
Initializing FFTW multithreading support...
log: Welcome to siril v1.4.0
log: Supported file types: BMP images, PIC images (IRIS), PGM and PPM binary images, RAW images, FITS-CFA images, Films, SER sequences, TIFF images, XISF images, JPG images, JPEG XL images, PNG images, HEIF images, AVIF images.
Created config dir /home/user/.config/siril
log: Setting CWD (Current Working Directory) to '/home/user/Pictures'
log: Parallel processing enabled: using 16 logical processors.
log: Color management active.
log: JPEG ICC profiles supported.

(siril:3287): GLib-CRITICAL **: 14:42:47.720: g_spawn_sync: assertion 'argv[0] != NULL' failed
Error, signal 11:
Please report this bug to: https://gitlab.com/free-astro/siril/issues
siril(+0x154d7d) [0x5647c3f18d7d]
/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libc.so.6(+0x419c0) [0x7f5e230419c0]
siril(+0x249066) [0x5647c400d066]
/nix/store/5qdsnc26nv61j5rrw492f19xav2rz45v-glib-2.86.1/lib/libglib-2.0.so.0(+0x9989d) [0x7f5e2a43389d]
/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libc.so.6(+0x9a97a) [0x7f5e2309a97a]
/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libc.so.6(+0x122d2c) [0x7f5e23122d2c]
```

I'll open an issue on siril's gitlab too.
