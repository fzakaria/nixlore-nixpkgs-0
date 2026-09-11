From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-09-05
Date: Fri, 11 Sep 2026 04:53:15 +0000
Message-ID: <560469.c5629668349@nixpkgs.nixlore.dev>
In-Reply-To: <560469@nixpkgs.nixlore.dev>
References: <560469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560469#issuecomment-5629668349
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notable regression(s):
- [x] `cachix` gets stuck and times out during aarch64-darwin build
  https://hydra.nixos.org/build/344815188/step/25/log/tail
  It's a nixpkgs-unstable channel **blocker**! (with devenv)
  Retried multiple times on different machines.
  Maintainers: @domenkozar @sandydoo
  Separated as #562481

- [ ] `python3Packages.ifcopenshell`
  https://hydra.nixos.org/build/345020322/step/3/log/tail
  Maintainers (geospatial): @imincik @autra @l0b0 @nh2 @nialov @sikmir @willcohen
