From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor-cli: init at 0-unstable-2025-08-22
Date: Sat, 09 Aug 2025 01:46:14 +0000
Message-ID: <432035.c3169631900@nixpkgs.nixlore.dev>
In-Reply-To: <432035@nixpkgs.nixlore.dev>
References: <432035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432035#issuecomment-3169631900
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 432035`
Commit: `0897ec3cffb524b2b5dead0b63fa5c57842e09d9`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- cursor-agent

---
### `aarch64-linux`

  :x: 1 package failed to build:

- cursor-agent

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- cursor-agent

---

Error logs: `x86_64-linux`

cursor-agent
<pre>          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/67x7pknz0qa2j16x02idf0x98lpcspah-gcc-wrapper-14.3.0/lib'),
          PosixPath('/nix/store/lv91pnk6dqvw0xmbi5irli7m6nikfr33-binutils-wrapper-2.44/lib')],
 'paths': [PosixPath('/nix/store/ilfzgsmjvvbc5ilz4zn8jh358h44qgh6-cursor-agent-2025.08.08-f57cb59')],
 'recursive': True,
 'runtime_dependencies': []}
searching for dependencies of /nix/store/ilfzgsmjvvbc5ilz4zn8jh358h44qgh6-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/rg
setting interpreter of /nix/store/ilfzgsmjvvbc5ilz4zn8jh358h44qgh6-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/node
searching for dependencies of /nix/store/ilfzgsmjvvbc5ilz4zn8jh358h44qgh6-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/node
    libstdc++.so.6 -> not found!
    libgcc_s.so.1 -> not found!
searching for dependencies of /nix/store/ilfzgsmjvvbc5ilz4zn8jh358h44qgh6-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/build/node_sqlite3.node
auto-patchelf: 2 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libstdc++.so.6 wanted by /nix/store/ilfzgsmjvvbc5ilz4zn8jh358h44qgh6-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/node
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/ilfzgsmjvvbc5ilz4zn8jh358h44qgh6-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/node
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>

---

Error logs: `aarch64-linux`

cursor-agent
<pre>          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/0r34311s7lka3iisjvhdaqpblqyk6g9f-gcc-wrapper-14.3.0/lib'),
          PosixPath('/nix/store/isdnv01pqwwwya8pwsbai2m7yyf5xhx5-binutils-wrapper-2.44/lib')],
 'paths': [PosixPath('/nix/store/lq5c3ap1acw9snpnkmbpmh0bkd7bm39w-cursor-agent-2025.08.08-f57cb59')],
 'recursive': True,
 'runtime_dependencies': []}
setting interpreter of /nix/store/lq5c3ap1acw9snpnkmbpmh0bkd7bm39w-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/rg
searching for dependencies of /nix/store/lq5c3ap1acw9snpnkmbpmh0bkd7bm39w-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/rg
    libgcc_s.so.1 -> not found!
setting interpreter of /nix/store/lq5c3ap1acw9snpnkmbpmh0bkd7bm39w-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/node
searching for dependencies of /nix/store/lq5c3ap1acw9snpnkmbpmh0bkd7bm39w-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/node
    libstdc++.so.6 -> not found!
    libgcc_s.so.1 -> not found!
searching for dependencies of /nix/store/lq5c3ap1acw9snpnkmbpmh0bkd7bm39w-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/build/node_sqlite3.node
auto-patchelf: 3 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/lq5c3ap1acw9snpnkmbpmh0bkd7bm39w-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/rg
error: auto-patchelf could not satisfy dependency libstdc++.so.6 wanted by /nix/store/lq5c3ap1acw9snpnkmbpmh0bkd7bm39w-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/node
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/lq5c3ap1acw9snpnkmbpmh0bkd7bm39w-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/node
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>
