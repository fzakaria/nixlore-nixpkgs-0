From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: update riscv64-unknown-linux-gnu bootstrap-files
Date: Fri, 13 Mar 2026 16:28:45 +0000
Message-ID: <498702.r3945378921@nixpkgs.nixlore.dev>
In-Reply-To: <498702@nixpkgs.nixlore.dev>
References: <498702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498702#pullrequestreview-3945378921
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
% nix build --no-link --print-out-paths /nix/store/j36xf3c6bpsrafkv08nk2213knz5jd0b-stdenv-bootstrap-tools-riscv64-unknown-linux-gnu
/nix/store/j36xf3c6bpsrafkv08nk2213knz5jd0b-stdenv-bootstrap-tools-riscv64-unknown-linux-gnu
% nix store add-file /nix/store/j36xf3c6bpsrafkv08nk2213knz5jd0b-stdenv-bootstrap-tools-riscv64-unknown-linux-gnu/on-server/bootstrap-tools.tar.xz
/nix/store/jp0nhs5cbz9hv358g3nyji4j8ncvvvg8-bootstrap-tools.tar.xz
% nix store add-path /nix/store/j36xf3c6bpsrafkv08nk2213knz5jd0b-stdenv-bootstrap-tools-riscv64-unknown-linux-gnu/on-server/busybox
/nix/store/50waq7vhx8lkwz322c0x3cwgglr1j215-busybox
% nix build --no-link --print-out-paths -f . --eval-system riscv64-linux pkgs.hello
/nix/store/qvazfaj4m45zfphqhc8f75g2sy7gc5w2-hello-2.12.2
```

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
