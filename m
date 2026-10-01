From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.astral-sh.ty: init at 2026.76.0
Date: Thu, 01 Oct 2026 07:51:07 +0000
Message-ID: <568537.c5927176273@nixpkgs.nixlore.dev>
In-Reply-To: <568537@nixpkgs.nixlore.dev>
References: <568537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568537#issuecomment-5927176273
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
johnrtitor@darwin01 ~ % nix build "github:nixos/nixpkgs/refs/pull/568537/merge#vscode-extensions.astral-sh.ty" --impure --print-out-paths
[50.5 MiB DL] copying '«github:nixos/nixpkgs/bcf32c7dc680ca7d9bd292a27d86b2fab9e2c4fa»/' to error: hash mismatch in fixed-output derivation '/nix/store/zfxqazgqylll2wyrl6mamwr26gvcwlns-astral-sh-ty.vsix.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-pGW+TEc69V50dmDdgbqBeFSrzRjfIVxp9NUX+CGQ84g=
error: Cannot build '/nix/store/m36kzyk42y8kcxm7kwmlw9r56pwh376w-vscode-extension-astral-sh-ty-2026.76.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ighypwzsghx3nm1ffhfc4ypmskhjhwb0-vscode-extension-astral-sh-ty-2026.76.0
nix build  --impure --print-out-paths  21.12s user 1.74s system 32% cpu 1:11.29 total
```
