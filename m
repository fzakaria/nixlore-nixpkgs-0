From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-26.11 iteration 1 - 2026-11-25
Date: Mon, 30 Nov 2026 05:52:47 +0000
Message-ID: <592855.c7270091880@nixpkgs.nixlore.dev>
In-Reply-To: <592855@nixpkgs.nixlore.dev>
References: <592855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592855#issuecomment-7270091880
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `virtualbox` build regressed, probably after `qt` updates
  https://hydra.nixos.org/build/355683107/step/2/log/tail
  (maybe it's just a missing `#include`?)
  Maintainers: @FriedrichAltheide @parthy
  e6ae977e95e3f
