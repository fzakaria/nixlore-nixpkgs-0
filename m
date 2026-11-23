From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-11-16
Date: Mon, 23 Nov 2026 05:29:57 +0000
Message-ID: <588926.c7092458841@nixpkgs.nixlore.dev>
In-Reply-To: <588926@nixpkgs.nixlore.dev>
References: <588926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588926#issuecomment-7092458841
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `python3Packages.pymupdf` regressed
  https://hydra.nixos.org/build/354176602/step/2/log/tail
  Maintainers: @sarahec
  I don't think it would block merging, but around 200 jobs depend on it.
