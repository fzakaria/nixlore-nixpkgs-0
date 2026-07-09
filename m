From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 9842 -> 9925
Date: Thu, 09 Jul 2026 04:54:17 +0000
Message-ID: <539705.c4921688475@nixpkgs.nixlore.dev>
In-Reply-To: <539705@nixpkgs.nixlore.dev>
References: <539705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539705#issuecomment-4921688475
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539705`
Commit: `d292dbb316ab51a314fcb8505a68c30f8d2a699b`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- llama-cpp
- llama-cpp-rocm
- llama-cpp-vulkan
- ramalama
- tabby

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- llama-cpp
- llama-cpp-vulkan
- ramalama
- tabby

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- llama-cpp-vulkan
- ramalama
- tabby

  :white_check_mark: 1 package built:

- llama-cpp

---

llama-cpp-vulkan
<pre>copying path &#x27;/nix/store/1s1ja608a5j11vpkinfckcfwa0rmz4ks-libffi-3.5.2&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/8as7p65r7xmc1z0ajl1cb484jfhdrl8s-lief-0.17.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/3k8bja1zdz103nshp73mx9rsjddf0nrk-temporal_capi-0.2.4&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/i75g01gdqxr0gm4g488yflj0q624cja1-merve-1.2.2&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/767s5537v71d14s6n063bgb9pgc8wkzc-nodejs-24.18.0-source&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/fhmw0jwf4zi4dv5c6faf8y16g4irwa79-prefetch-npm-deps-0.1.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/sw1kxfm4lw2925hvbnrbsqdc73w2lllf-libffi-3.5.2-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/jzihqj0y9spbaywg4n8y0fb5ks1wy6w6-npm-config-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/gr90zj7cnkpgi0133rl18zqx0gdilflj-nodejs-slim-26.5.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/vra2fzjj7ws95lx0d6i28dv8cpb74sj9-nodejs-slim-26.5.0-npm&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/vnacgx48dihv7zhp74y2vw03wm11dmnc-nodejs-26.5.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
Read from remote host darwin-build-box.nix-community.org: Connection reset by peer
client_loop: send disconnect: Broken pipe
Read from remote host darwin-build-box.nix-community.org: Connection reset by peer
client_loop: send disconnect: Broken pipe</pre>
