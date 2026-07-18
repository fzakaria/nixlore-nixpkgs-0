From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-26.05 iteration 2 - 2026-07-08
Date: Sat, 18 Jul 2026 05:53:14 +0000
Message-ID: <538950.c5010138633@nixpkgs.nixlore.dev>
In-Reply-To: <538950@nixpkgs.nixlore.dev>
References: <538950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538950#issuecomment-5010138633
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `mailmanPackages.hyperkitty` fails to build/test now
  https://hydra.nixos.org/build/338133191/nixlog/2/tail
  It looks well reproducible.  I see no newer release upstream.
  Nixpkgs unstable/master suffers from this as well, but there we also migrated python from 3.13 to 3.14 in the same cycle.
  Maintainer: @alyssais
