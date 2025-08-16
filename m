From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: 2025.1.2.1 -> 2025.2.2
Date: Sat, 16 Aug 2025 10:53:45 +0000
Message-ID: <434197.c3193581883@nixpkgs.nixlore.dev>
In-Reply-To: <434197@nixpkgs.nixlore.dev>
References: <434197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434197#issuecomment-3193581883
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 434197`
Commit: `c1fbc4033b3e4c2295c809e34439c15e536604d5`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- jetbrains.rider

  :white_check_mark: 4 packages built:

- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.pycharm-community-bin
- jetbrains.pycharm-professional

---

Error logs: `x86_64-linux`

jetbrains.rider
<pre>skipping /nix/store/wqkwafb8ayrljd1n5blyh3pz6by0sapc-rider-2025.2/rider/plugins/cidr-debugger/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_csv.cpython-38-aarch64-linux-gnu.so because its architecture (AArch64) differs from target (x64)
skipping /nix/store/wqkwafb8ayrljd1n5blyh3pz6by0sapc-rider-2025.2/rider/plugins/cidr-debugger/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_lzma.cpython-38-aarch64-linux-gnu.so because its architecture (AArch64) differs from target (x64)
skipping /nix/store/wqkwafb8ayrljd1n5blyh3pz6by0sapc-rider-2025.2/rider/plugins/cidr-debugger/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_asyncio.cpython-38-aarch64-linux-gnu.so because its architecture (AArch64) differs from target (x64)
skipping /nix/store/wqkwafb8ayrljd1n5blyh3pz6by0sapc-rider-2025.2/rider/plugins/cidr-debugger/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_hashlib.cpython-38-aarch64-linux-gnu.so because its architecture (AArch64) differs from target (x64)
skipping /nix/store/wqkwafb8ayrljd1n5blyh3pz6by0sapc-rider-2025.2/rider/plugins/cidr-debugger/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_json.cpython-38-aarch64-linux-gnu.so because its architecture (AArch64) differs from target (x64)
skipping /nix/store/wqkwafb8ayrljd1n5blyh3pz6by0sapc-rider-2025.2/rider/plugins/cidr-debugger/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_posixsubprocess.cpython-38-aarch64-linux-gnu.so because its architecture (AArch64) differs from target (x64)
skipping /nix/store/wqkwafb8ayrljd1n5blyh3pz6by0sapc-rider-2025.2/rider/plugins/cidr-debugger/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_xxtestfuzz.cpython-38-aarch64-linux-gnu.so because its architecture (AArch64) differs from target (x64)
skipping /nix/store/wqkwafb8ayrljd1n5blyh3pz6by0sapc-rider-2025.2/rider/plugins/cidr-debugger/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_md5.cpython-38-aarch64-linux-gnu.so because its architecture (AArch64) differs from target (x64)
skipping /nix/store/wqkwafb8ayrljd1n5blyh3pz6by0sapc-rider-2025.2/rider/plugins/cidr-debugger/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/math.cpython-38-aarch64-linux-gnu.so because its architecture (AArch64) differs from target (x64)
skipping /nix/store/wqkwafb8ayrljd1n5blyh3pz6by0sapc-rider-2025.2/rider/plugins/cidr-debugger/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_blake2.cpython-38-aarch64-linux-gnu.so because its architecture (AArch64) differs from target (x64)
skipping /nix/store/wqkwafb8ayrljd1n5blyh3pz6by0sapc-rider-2025.2/rider/plugins/cidr-debugger/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_multiprocessing.cpython-38-aarch64-linux-gnu.so because its architecture (AArch64) differs from target (x64)
skipping /nix/store/wqkwafb8ayrljd1n5blyh3pz6by0sapc-rider-2025.2/rider/plugins/cidr-debugger/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_datetime.cpython-38-aarch64-linux-gnu.so because its architecture (AArch64) differs from target (x64)
skipping /nix/store/wqkwafb8ayrljd1n5blyh3pz6by0sapc-rider-2025.2/rider/plugins/cidr-debugger/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_crypt.cpython-38-aarch64-linux-gnu.so because its architecture (AArch64) differs from target (x64)
skipping /nix/store/wqkwafb8ayrljd1n5blyh3pz6by0sapc-rider-2025.2/rider/plugins/cidr-debugger/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_codecs_tw.cpython-38-aarch64-linux-gnu.so because its architecture (AArch64) differs from target (x64)
skipping /nix/store/wqkwafb8ayrljd1n5blyh3pz6by0sapc-rider-2025.2/rider/plugins/cidr-debugger/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/resource.cpython-38-aarch64-linux-gnu.so because its architecture (AArch64) differs from target (x64)
skipping /nix/store/wqkwafb8ayrljd1n5blyh3pz6by0sapc-rider-2025.2/rider/plugins/cidr-debugger/bin/lldb/linux/aarch64/lib/python3.8/site-packages/lldb/_lldb.so because its architecture (AArch64) differs from target (x64)
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libxcb-keysyms.so.1 wanted by /nix/store/wqkwafb8ayrljd1n5blyh3pz6by0sapc-rider-2025.2/rider/plugins/rider-plugins-renderdoc/runtime/linux-x86_64/librenderdoc.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>
