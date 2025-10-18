From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-10-07
Date: Sat, 18 Oct 2025 16:44:19 +0000
Message-ID: <449539.c3418643568@nixpkgs.nixlore.dev>
In-Reply-To: <449539@nixpkgs.nixlore.dev>
References: <449539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449539#issuecomment-3418643568
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-small channel (would-be-) blockers:
- [x] `nixosTests.latestKernel.login`
  https://hydra.nixos.org/build/310245394/nixlog/12/tail
  on both linux platforms; I let Hydra retry and also tried locally
  https://github.com/NixOS/nixpkgs/pull/453603
- [x] `opensshTest`
  (beware: it's something else than `nixosTests.openssh`)
  https://hydra.nixos.org/build/310245424/nixlog/2/tail
  doesn't happen on x86_64 for me, but reproducible on aarch64 on Hydra
  Opened separately as https://github.com/NixOS/nixpkgs/issues/453782
