From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.5.0 -> 18.12.0
Date: Tue, 09 Jun 2026 17:12:04 +0000
Message-ID: <527809.c4662156468@nixpkgs.nixlore.dev>
In-Reply-To: <527809@nixpkgs.nixlore.dev>
References: <527809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527809#issuecomment-4662156468
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

idk why but I'm still getting a sha mismatch but I'm definitely on your latest branch
```
error: hash mismatch in fixed-output derivation '/nix/store/dxzwflls8is3jnkly464rvz50w9zbmc6-super-productivity-deps-18.9.1.drv':
           likely URL: (unknown)
            specified: sha256-xfLhEfVH/JyTXqfaZCtTYjaNdhQaX43TC7NYDZ8qJ8U=
                  got: sha256-JVw/mLzgV1nPU5401oAdWpBl7BLFFwoXtt3VadpiIuw=
        expected path: /nix/store/0zimafc0faknk16nhv017ipvrx8pcf28-super-productivity-deps-18.9.1
             got path: /nix/store/s6qcwwhzyafvp6pa0b7pa5fbyjik3cbz-super-productivity-deps-18.9.1
error: 1 dependencies of derivation '/nix/store/scvmgjs88561frxr560bvbhg1lq4cvsa-super-productivity-18.9.1.drv' failed to build
⏎
❯ git pull
From github.com:pineapplehunter/nixpkgs
 * branch                      supprod-update -> FETCH_HEAD
Already up to date.
❯ git log -1
commit 437b054c0808a887aac27997f8c1f472cc988e5a (HEAD -> supprod-update)
Author: Shogo Takata <shogo-takata@st.go.tuat.ac.jp>
Date:   Thu Jun 4 09:06:25 2026 +0900

    super-productivity: 18.5.0 -> 18.9.1

    Upstream v18.8.0 added an ext-idle-notify helper for Wayland idle
    detection, built from electron/wayland-idle-helper/ with Rust. The
    helper is built separately as an inline rustPlatform.buildRustPackage
    derivation.
    Also updates the desktop entry to match upstream.

    Assisted-by: opencode deepseek-v4-flash-free
```
