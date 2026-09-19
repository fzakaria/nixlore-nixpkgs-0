From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libc: fix build
Date: Sat, 19 Sep 2026 01:02:58 +0000
Message-ID: <564733.c5738082251@nixpkgs.nixlore.dev>
In-Reply-To: <564733@nixpkgs.nixlore.dev>
References: <564733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564733#issuecomment-5738082251
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564733`
Commit: `2ac6bb3f1b745d874d0b6dbefb999eb8e932ac9a`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- llvmPackages.libc-full (llvmPackages_21.libc-full)

  :white_check_mark: 7 packages built:

- llvmPackages.libc (llvmPackages.libc-overlay, llvmPackages_21.libc, llvmPackages_21.libc-overlay)
- llvmPackages_20.libc (llvmPackages_20.libc-overlay)
- llvmPackages_20.libc-full
- llvmPackages_22.libc (llvmPackages_22.libc-overlay)
- llvmPackages_22.libc-full
- llvmPackages_23.libc (llvmPackages_23.libc-overlay)
- llvmPackages_23.libc-full

---

llvmPackages.libc-full
<pre>[312/1207] Generating header dirent.h from /build/libc-src-21.1.8/runtimes/../libc/include/dirent.yaml
[313/1207] Generating header uchar.h from /build/libc-src-21.1.8/runtimes/../libc/include/uchar.yaml
[314/1207] Building CXX object libc/src/strings/CMakeFiles/libc.src.strings.bcopy.dir/bcopy.cpp.o
[315/1207] Generating header sys/epoll.h from /build/libc-src-21.1.8/runtimes/../libc/include/sys/epoll.yaml
[316/1207] Generating header stdfix.h from /build/libc-src-21.1.8/runtimes/../libc/include/stdfix.yaml
[317/1207] Generating header sys/select.h from /build/libc-src-21.1.8/runtimes/../libc/include/sys/select.yaml
[318/1207] Generating header sys/ioctl.h from /build/libc-src-21.1.8/runtimes/../libc/include/sys/ioctl.yaml
[319/1207] Generating header sys/uio.h from /build/libc-src-21.1.8/runtimes/../libc/include/sys/uio.yaml
[320/1207] Generating header sys/resource.h from /build/libc-src-21.1.8/runtimes/../libc/include/sys/resource.yaml
[321/1207] Generating header sys/types.h from /build/libc-src-21.1.8/runtimes/../libc/include/sys/types.yaml
[322/1207] Generating header sys/stat.h from /build/libc-src-21.1.8/runtimes/../libc/include/sys/stat.yaml
[323/1207] Generating header sys/socket.h from /build/libc-src-21.1.8/runtimes/../libc/include/sys/socket.yaml
[324/1207] Generating header poll.h from /build/libc-src-21.1.8/runtimes/../libc/include/poll.yaml
[325/1207] Generating header setjmp.h from /build/libc-src-21.1.8/runtimes/../libc/include/setjmp.yaml
[326/1207] Generating header threads.h from /build/libc-src-21.1.8/runtimes/../libc/include/threads.yaml
[327/1207] Generating header sys/wait.h from /build/libc-src-21.1.8/runtimes/../libc/include/sys/wait.yaml
[328/1207] Generating header signal.h from /build/libc-src-21.1.8/runtimes/../libc/include/signal.yaml
[329/1207] Generating header pthread.h from /build/libc-src-21.1.8/runtimes/../libc/include/pthread.yaml
[330/1207] Generating header math.h from /build/libc-src-21.1.8/runtimes/../libc/include/math.yaml
ninja: build stopped: subcommand failed.</pre>
