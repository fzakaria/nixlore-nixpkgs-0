From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-08-07
Date: Sat, 08 Aug 2026 09:35:56 +0000
Message-ID: <550199.c5225539667@nixpkgs.nixlore.dev>
In-Reply-To: <550199@nixpkgs.nixlore.dev>
References: <550199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550199#issuecomment-5225539667
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.typing-inspection` fails (reproducibly)
  https://hydra.nixos.org/build/341245012/step/3/log/tail
  That blocks at least around 10k jobs.
  Maintainer: @dotlambda
  9b55d5e439568000afa4752ea11db12f7933661e
