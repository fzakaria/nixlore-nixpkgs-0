From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-04-07
Date: Sat, 18 Apr 2026 06:25:41 +0000
Message-ID: <507470.c4273018756@nixpkgs.nixlore.dev>
In-Reply-To: <507470@nixpkgs.nixlore.dev>
References: <507470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507470#issuecomment-4273018756
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.jupyterlab-server` fails some tests
  https://hydra.nixos.org/build/326351070/nixlog/2/tail
  .meta.maintainers: @GaetanLepage @natsukium @thomasjm
  It's one of the biggest *-linux regressions in terms of job count (a couple hundred); retrying doesn't seem to help.
  https://github.com/NixOS/nixpkgs/pull/511097
