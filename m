From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-10-08
Date: Wed, 14 Oct 2026 07:00:28 +0000
Message-ID: <571813.c6162801779@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813#issuecomment-6162801779
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `rocmPackages` broke, as someone was touching the default LLVM again, and ROCM often breaks during that
  Log: https://hydra.nixos.org/build/349228116/step/1/log/tail
  Maintainers: @NixOS/rocm
  https://github.com/NixOS/nixpkgs/pull/575036
