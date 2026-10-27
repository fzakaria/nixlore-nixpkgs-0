From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-26.05 iteration 9 - 2026-10-16
Date: Tue, 27 Oct 2026 10:44:47 +0000
Message-ID: <575490.c6439917658@nixpkgs.nixlore.dev>
In-Reply-To: <575490@nixpkgs.nixlore.dev>
References: <575490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575490#issuecomment-6439917658
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `python3Packages.imageio` fails some pillow tests now
  https://hydra.nixos.org/build/350918096/step/1/log/tail
  Maintainers: @Luflosi
- [x] `python3Packages.openapi-core` fails tests
  deprecations similar to 05c1067067263ab0945cd6a68da869fea49160b9 but needs more tweaking apparently
  https://hydra.nixos.org/build/350919522/step/1/log/tail
  Maintainers: @dotlambda
  https://github.com/NixOS/nixpkgs/pull/579624
