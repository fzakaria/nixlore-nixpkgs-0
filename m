From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-07-15
Date: Sun, 19 Jul 2026 18:05:39 +0000
Message-ID: <541843.c5016817265@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843#issuecomment-5016817265
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `rocmPackages` are almost all dead, as llvm patches don't apply anymore
  https://hydra.nixos.org/build/338450544/nixlog/1/tail
  I don't know why the rocm's llvm is done this way, but 4f7c60edb1be820 clashed with that.
  Maintainers: @nixos/rocm I guess.
  https://github.com/NixOS/nixpkgs/pull/543676
