From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mprime: 30.19b21 -> 31.04b02, modernize, add doc
Date: Sun, 01 Mar 2026 23:11:54 +0000
Message-ID: <495350.c3981257911@nixpkgs.nixlore.dev>
In-Reply-To: <495350@nixpkgs.nixlore.dev>
References: <495350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495350#issuecomment-3981257911
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495350`
Commit: `d3f4366867163ead0c245b77508915d56d48e9de`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mprime

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- mprime

---

Error logs: `x86_64-darwin`

mprime
<pre>copying path &#x27;/nix/store/wlagcyg7n0rjvkd3472gvpjzzi29cm15-libedit-20251016-3.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/zbvk66f22gydkq6y8xdggy3hj16vi22l-libidn2-2.3.8-bin&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/mw9w3z8sby7zahis4l2mlxl01r4wyr02-libpsl-0.21.5-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/v3gizbcd0zfz4vrz7nkl4pxvi0cf2vch-nghttp3-1.14.0-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/qfa0bawy86b0r9zgqa1xn65y59afri3w-ngtcp2-1.19.0-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/2g103jk7iwd0pmx66igrddcv23l6dxl7-libssh2-1.11.1-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/i461ss66sp1a651fzl6lnbrris0jlhwv-brotli-1.2.0-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/1gk8mc87w079722wb505d5w42msm16m1-hwloc-2.12.2&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/mdd9kb1q307i6g4n01j1fqq1xnf78z2r-nghttp2-1.67.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/yfr3gsa4p9hincg1rswzimzn9wqiiwjj-hwloc-2.12.2-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/gbz1w9h8c07lvh9dl9mlr1h70r8rg8yc-krb5-1.22.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/jz30z1zskwb7jxcrx4h9hkdrmp4cbia8-libidn2-2.3.8-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/2i2lnx4fb8hdcankmxygmkkmlcmwhf0y-nghttp2-1.67.1-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/lpd6arv0sr9j9fw0jdd100ggn31gpcjp-krb5-1.22.1-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/z9p4mip0pp3f7a3f4zway65karvv3dxl-curl-8.18.0-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
Running phase: unpackPhase
unpacking source archive /nix/store/092m286swz2d3j5frqbyg0rhpnd89qb8-source
source root is source
Running phase: patchPhase
substituteStream() in derivation mprime-31.04b02: ERROR: pattern -Wl\,-Bstatic doesn&#x27;t match anything in file &#x27;macosx64/makefile&#x27;</pre>
