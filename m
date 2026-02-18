From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-02-08
Date: Wed, 18 Feb 2026 11:28:43 +0000
Message-ID: <488406.c3920282129@nixpkgs.nixlore.dev>
In-Reply-To: <488406@nixpkgs.nixlore.dev>
References: <488406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488406#issuecomment-3920282129
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.scikit-build-core` now fails some tests on aarch64-darwin
  (curiously it passes on x86_64-darwin)
  https://hydra.nixos.org/build/321573168
  Report says that this blocks ~1.6k jobs.
  Maintainer: @veprbl
