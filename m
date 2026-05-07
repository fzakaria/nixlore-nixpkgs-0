From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdarr-node: 2.66.01 -> 2.74.01
Date: Thu, 07 May 2026 00:38:31 +0000
Message-ID: <507242.c4393223608@nixpkgs.nixlore.dev>
In-Reply-To: <507242@nixpkgs.nixlore.dev>
References: <507242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507242#issuecomment-4393223608
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507242`
Commit: [`2f3e50ba6e0e30bb9b23e6043e2b5677b908e93d`](https://github.com/NixOS/nixpkgs/commit/2f3e50ba6e0e30bb9b23e6043e2b5677b908e93d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f3e50ba6e0e30bb9b23e6043e2b5677b908e93d..pull/507242/head))
Merge: [`66904a94c626b9803b6552e5a0bdf5df99d0d79f`](https://github.com/NixOS/nixpkgs/commit/66904a94c626b9803b6552e5a0bdf5df99d0d79f)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25469059758

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tdarr
- tdarr-server

  :white_check_mark: 1 package built:

- tdarr-node

---

Error logs: `x86_64-linux`

tdarr-server
<pre>    libstdc++.so.6 -&gt; found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
skipping /nix/store/q6sl34zxmcd95zpc7p1s46grjy5jxnqg-tdarr-server-2.70.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-arm/bcrypt.glibc.node because its architecture (ARM) differs from target (x64)
skipping /nix/store/q6sl34zxmcd95zpc7p1s46grjy5jxnqg-tdarr-server-2.70.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-arm/bcrypt.musl.node because its architecture (ARM) differs from target (x64)
skipping /nix/store/q6sl34zxmcd95zpc7p1s46grjy5jxnqg-tdarr-server-2.70.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-arm64/bcrypt.glibc.node because its architecture (AArch64) differs from target (x64)
skipping /nix/store/q6sl34zxmcd95zpc7p1s46grjy5jxnqg-tdarr-server-2.70.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-arm64/bcrypt.musl.node because its architecture (AArch64) differs from target (x64)
searching for dependencies of /nix/store/q6sl34zxmcd95zpc7p1s46grjy5jxnqg-tdarr-server-2.70.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-x64/bcrypt.glibc.node
    libstdc++.so.6 -&gt; found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/q6sl34zxmcd95zpc7p1s46grjy5jxnqg-tdarr-server-2.70.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-x64/bcrypt.musl.node
    libstdc++.so.6 -&gt; found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
    libc.musl-x86_64.so.1 -&gt; not found!
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/q6sl34zxmcd95zpc7p1s46grjy5jxnqg-tdarr-server-2.70.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-x64/bcrypt.musl.node
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- tdarr
- tdarr-node
- tdarr-server

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- tdarr
- tdarr-node
- tdarr-server
