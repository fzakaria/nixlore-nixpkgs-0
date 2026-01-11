From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys-slang: init at 0-unstable-2025-12-15
Date: Sun, 11 Jan 2026 12:46:02 +0000
Message-ID: <472800.rc2679512082@nixpkgs.nixlore.dev>
In-Reply-To: <472800.patch.ca86215dbdf6@nixpkgs.nixlore.dev>
References: <472800@nixpkgs.nixlore.dev> <472800.patch.ca86215dbdf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472800#discussion_r2679512082
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys-slang/package.nix b/pkgs/by-name/yo/yosys-slang/package.nix

Still got hash mismatch:
```
Total 130 (delta 6), reused 123 (delta 0), pack-reused 0 (from 0)
Enumerating objects: 130, done.
Nothing new to pack.
error: hash mismatch in fixed-output derivation '/nix/store/pwlipqm4ykbd7zr3cly26xf5f0r8d78b-source.drv':
         specified: sha256-kfu59/M3+IM+5ZMd+Oy4IZf4JWuVtPDlkHprk0FB8t4=
            got:    sha256-5y1fQLXLUv9R98CVezYvPpxRSzJyeAKh8g++yTZVlgQ=
error: Cannot build '/nix/store/h1a9ivy7wqqzq67kqh5b2x7v97r0dw5h-yosys-slang-0-unstable-2025-12-15.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/248c0xdrwgihwj3qxvp32jcj1spvdkxy-yosys-slang-0-unstable-2025-12-15
```
https://github.com/NixOS/nixpkgs/pull/472800/checks?check_run_id=60026979158
