From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-functional-tests: test failure: local-overlay-store - nix-functional-tests:stale-file-handle
Date: Fri, 06 Mar 2026 02:25:50 +0000
Message-ID: <496466.c4009129311@nixpkgs.nixlore.dev>
In-Reply-To: <496466@nixpkgs.nixlore.dev>
References: <496466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496466#issuecomment-4009129311
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here with the nix fork from DeterminateSystems:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3-cachyos-lto, NixOS, 25.11 (Xantusia), 25.11.20260225.1267bb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.16.3) 2.33.3`
 - nixpkgs: `/nix/store/2fmdx1a2b9hkss7i43az0xfslhkd7hm4-source`

might be related: https://github.com/DeterminateSystems/nix-src/pull/371 https://github.com/nixops4/nixops4-nixos/issues/17 https://github.com/oddlama/nixos-config-tui/issues/2
