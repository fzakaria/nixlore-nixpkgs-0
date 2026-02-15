From: "xdadrm" <xdadrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miktex: fix pdflatex segfault
Date: Sun, 15 Feb 2026 14:14:50 +0000
Message-ID: <489104.rc2809347908@nixpkgs.nixlore.dev>
In-Reply-To: <489104.rc2790588561@nixpkgs.nixlore.dev>
References: <489104@nixpkgs.nixlore.dev> <489104.rc2790588561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489104#discussion_r2809347908
X-GitHub-Login: xdadrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miktex/package.nix b/pkgs/by-name/mi/miktex/package.nix

[aarch64-ppc64le-signed-char.patch](https://github.com/user-attachments/files/25325376/aarch64-ppc64le-signed-char.patch)

@qbisi adding this patch file and including it like ./find-exectables-in-path.patch in packages.nix:114 should replicate exactly what's in https://github.com/MiKTeX/miktex/issues/1440#issuecomment-2857567369  and make the changes to env = in lines 203-205 redundant.
