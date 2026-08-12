From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-08-07
Date: Wed, 12 Aug 2026 04:27:18 +0000
Message-ID: <550199.c5262275014@nixpkgs.nixlore.dev>
In-Reply-To: <550199@nixpkgs.nixlore.dev>
References: <550199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550199#issuecomment-5262275014
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think these are blocking the merge:

- [x] `python3Packages.mlflow` fails now
  It doesn't accept updated .cryptography: https://hydra.nixos.org/build/341536350/step/1/log/tail
  Maintainers: @GaetanLepage @gquetel
  #551777 
  
- [x] `folly` just needs to adjust `#include`s perhaps?
  https://hydra.nixos.org/build/341091198/step/4/log/tail
  Maintainers: @pierreis @emilazy @techknowlogick @lf-
  https://github.com/NixOS/nixpkgs/pull/547897
