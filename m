From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-11-02
Date: Sun, 09 Nov 2025 21:41:26 +0000
Message-ID: <457894.c3508862378@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894#issuecomment-3508862378
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `arrow-cpp` broken on *- darwin
  https://hydra.nixos.org/build/312785283#tabs-buildsteps
  https://hydra.nixos.org/build/312785286#tabs-buildsteps
  four attempts on Hydra, a few local ones; seems consistent
  .meta.maintainers: @tobim @veprbl @cpcloud
  https://github.com/NixOS/nixpkgs/issues/460687
  a4402b261014
