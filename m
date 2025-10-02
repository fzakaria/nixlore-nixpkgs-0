From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cpp: 1.7.6 -> 1.8.0, fix CoreML support
Date: Thu, 02 Oct 2025 10:15:56 +0000
Message-ID: <447887.c3360325111@nixpkgs.nixlore.dev>
In-Reply-To: <447887@nixpkgs.nixlore.dev>
References: <447887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447887#issuecomment-3360325111
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447887`
Commit: `e7554d384d3a8c96246702ee74c1e7f32a081234`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- ffmpeg_8-full
- ffmpeg_8-full.bin
- ffmpeg_8-full.data
- ffmpeg_8-full.dev
- ffmpeg_8-full.doc
- ffmpeg_8-full.lib
- ffmpeg_8-full.man
- galene-stt
- whisper-cpp
- whisper-cpp-vulkan

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- ffmpeg_8-full
- ffmpeg_8-full.bin
- ffmpeg_8-full.data
- ffmpeg_8-full.dev
- ffmpeg_8-full.doc
- ffmpeg_8-full.lib
- ffmpeg_8-full.man
- galene-stt
- whisper-cpp
- whisper-cpp-vulkan

---

Error logs: `x86_64-linux`

whisper-cpp
<pre>https://cache.nixos.org/8g17dh1adnymi8im6hhwygadadzyays8.narinfo</pre>

whisper-cpp-vulkan
<pre>https://cache.nixos.org/nar/1jgqa2lyd37niph20wq9zyjmnyb4v14rmcdkgviws3kl3zxxh5sc.nar.xz
https://cache.nixos.org/nar/0p3a3dl57dwv1pij5c9ifhamr5ha9gpnbzwvz2i0658sv3ldh3pd.nar.xz
https://cache.nixos.org/nar/0zph6dswc0ggfxrzf6l80frw1jfzrwsmm7xy7z7bcrkk38sa643q.nar.xz
https://cache.nixos.org/nar/0c302p1bv5gj55br3ffcg0l3zmrwymdvrwipya0l1l7p2h28m8yj.nar.xz
https://cache.nixos.org/nar/04zqk9ivsblis38v4jajf3zza02pp8ngjr3z358zdwhqspmslslp.nar.xz
https://cache.nixos.org/nar/1zkfjhf8lssqypbcqpgmq2m75lwykq2szw5syx6qd8xqiz2yrl16.nar.xz
https://cache.nixos.org/nar/0y5a9f72chv2gxis2nzg7zsbl2fbzaxvxmmfmd7hp9icgvqamqw9.nar.xz
https://cache.nixos.org/nar/0mzb21k7ysw811qqi09kbwwy58s5a1dsgnlfm8xnplhjn55xvamh.nar.xz
https://cache.nixos.org/nar/0dfp9563xs92zgji1qdrjsb44jkbc6zgqcj9lv0ygz9bicvjv5y8.nar.xz
https://cache.nixos.org/nar/1ck4g52jw93r8pxk73g8jblfkk9sar1yqj93557gpns0zljzgvla.nar.xz
https://cache.nixos.org/nar/1vbmfdaq85dxlzjhiwhfqb1m3xsp4nwjkg1n1bflizr207qmad75.nar.xz
https://cache.nixos.org/nar/00d4w14s7484wpibg98wirilp144hga9z7va3rksxyav3ywjf01b.nar.xz
https://cache.nixos.org/nar/1rd87zr4vkv460wj0k9vky4kh7s65axwrmqfkr9j87x59pbnz0r6.nar.xz
https://cache.nixos.org/nar/0cmy0hqj214jlhn4ljscj3drb6a2lcdk5bc35pwl3imgf3c0ivdm.nar.xz
https://cache.nixos.org/nar/02i6knf814zbj3lv9a0g4nh69c6426x50b1wcjykhd87cx943i4q.nar.xz
https://cache.nixos.org/nar/1vw3ysr9ds9mnyffsz5n4blvb246rx33h7i2m5vfzjm3ygkqml5x.nar.xz
https://cache.nixos.org/nar/0167xjpyghkvn432piwfvm7jh2f07wg9jw4r2nhvipxb8xf8wmir.nar.xz
https://cache.nixos.org/nar/12gc6bm4lbzdg4i9h7xhhviwd85lxx6hl03hddlvcvxm3zp638vi.nar.xz
https://cache.nixos.org/nar/0hnlvbgs7nsm0m1n5cp4a56yxdfy4r2ghwkgb48b0ldy0ym0bkk8.nar.xz
https://cache.nixos.org/zjl90ry0zpff6ab70jschhjh5s60vg11.narinfo</pre>

---

Error logs: `aarch64-linux`

whisper-cpp
<pre>
CMake Error at src/CMakeLists.txt:149 (install):
  install TARGETS given target &quot;whisper.coreml&quot; which does not exist.

CMake Error at src/CMakeLists.txt:150 (install):
  install TARGETS given target &quot;whisper.coreml&quot; which does not exist.

CMake Error at src/CMakeLists.txt:151 (install):
  install TARGETS given target &quot;whisper.coreml&quot; which does not exist.

CMake Error at src/CMakeLists.txt:152 (install):
  install TARGETS given target &quot;whisper.coreml&quot; which does not exist.

-- SDL2_INCLUDE_DIRS = /nix/store/rghhkizlwf5ya10s3ns0ykclvdx7gbmp-sdl2-compat-2.32.56-dev/include;/nix/store/rghhkizlwf5ya10s3ns0ykclvdx7gbmp-sdl2-compat-2.32.56-dev/include/SDL2;/nix/store/rghhkizlwf5ya10s3ns0ykclvdx7gbmp-sdl2-compat-2.32.56-dev/include/SDL2;/nix/store/rghhkizlwf5ya10s3ns0ykclvdx7gbmp-sdl2-compat-2.32.56-dev/include/SDL2
-- SDL2_LIBRARIES    = SDL2::SDL2main;SDL2::SDL2
-- Configuring incomplete, errors occurred!</pre>
