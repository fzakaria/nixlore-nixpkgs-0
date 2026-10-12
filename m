From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-10-08
Date: Mon, 12 Oct 2026 05:27:32 +0000
Message-ID: <571813.c6118319515@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813#issuecomment-6118319515
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.py-cpuinfo2` fails a test on darwin
  https://hydra.nixos.org/build/348817273/step/4/log/tail
  This regression blocks 2k-3k builds.
  Applying https://github.com/akx/py-cpuinfo2/pull/16 did not help for me.
  Maintainers: @fabaff
  
  Worked around by https://github.com/NixOS/nixpkgs/pull/573910
