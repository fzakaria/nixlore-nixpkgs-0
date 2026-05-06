From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpac: 2.4.0 -> 26.02.0
Date: Wed, 06 May 2026 12:59:55 +0000
Message-ID: <517291.c4388261760@nixpkgs.nixlore.dev>
In-Reply-To: <517291@nixpkgs.nixlore.dev>
References: <517291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517291#issuecomment-4388261760
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517291`
Commit: [`6520f559dc7d1711e32435d5289104de0a448d16`](https://github.com/NixOS/nixpkgs/commit/6520f559dc7d1711e32435d5289104de0a448d16) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6520f559dc7d1711e32435d5289104de0a448d16..pull/517291/head))
Merge: [`7e2c2ba481aabc5630c637c8958f5dc60daca601`](https://github.com/NixOS/nixpkgs/commit/7e2c2ba481aabc5630c637c8958f5dc60daca601)

Logs: https://github.com/thesn10/nixpkgs-review-gha/actions/runs/25435367254

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tdarr
- tdarr-server

  :white_check_mark: 3 packages built:

- ccextractor
- dash-mpd-cli
- gpac

---

Error logs: `x86_64-linux`

tdarr-server
<pre>    libstdc++.so.6 -&gt; found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
skipping /nix/store/fs36byfz37nx4f8p112m44ibzgnxgz42-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-arm/bcrypt.glibc.node because its architecture (ARM) differs from target (x64)
skipping /nix/store/fs36byfz37nx4f8p112m44ibzgnxgz42-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-arm/bcrypt.musl.node because its architecture (ARM) differs from target (x64)
skipping /nix/store/fs36byfz37nx4f8p112m44ibzgnxgz42-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-arm64/bcrypt.glibc.node because its architecture (AArch64) differs from target (x64)
skipping /nix/store/fs36byfz37nx4f8p112m44ibzgnxgz42-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-arm64/bcrypt.musl.node because its architecture (AArch64) differs from target (x64)
searching for dependencies of /nix/store/fs36byfz37nx4f8p112m44ibzgnxgz42-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-x64/bcrypt.glibc.node
    libstdc++.so.6 -&gt; found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/fs36byfz37nx4f8p112m44ibzgnxgz42-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-x64/bcrypt.musl.node
    libstdc++.so.6 -&gt; found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
    libc.musl-x86_64.so.1 -&gt; not found!
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/fs36byfz37nx4f8p112m44ibzgnxgz42-tdarr-server-2.66.01/share/tdarr-server/node_modules/bcrypt/prebuilds/linux-x64/bcrypt.musl.node
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- ccextractor
- dash-mpd-cli
- gpac
- tdarr
- tdarr-server

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- ccextractor
- dash-mpd-cli
- gpac
- tdarr
- tdarr-server

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- ccextractor
- dash-mpd-cli
- gpac
- tdarr
- tdarr-server
