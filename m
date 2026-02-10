From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miktex: fix pdflatex segfault
Date: Tue, 10 Feb 2026 22:26:07 +0000
Message-ID: <489104.rc2790588561@nixpkgs.nixlore.dev>
In-Reply-To: <489104.patch.f86fc65fd47a@nixpkgs.nixlore.dev>
References: <489104@nixpkgs.nixlore.dev> <489104.patch.f86fc65fd47a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489104#discussion_r2790588561
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miktex/package.nix b/pkgs/by-name/mi/miktex/package.nix

The exact condition should be https://github.com/MiKTeX/miktex/issues/1440#issuecomment-2857567369, ppc and arm.
