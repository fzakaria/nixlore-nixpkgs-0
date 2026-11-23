From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-11-16
Date: Mon, 23 Nov 2026 07:55:06 +0000
Message-ID: <588926.c7094839905@nixpkgs.nixlore.dev>
In-Reply-To: <588926@nixpkgs.nixlore.dev>
References: <588926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588926#issuecomment-7094839905
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `blender` regression is notable, perhaps
  https://hydra.nixos.org/build/354430673/step/1/log
  I suspect it got triggered by cmake upgrade.
  Maintainers: @amarshall @veprbl
  EDIT: `@K900` is looking into that; fixed in ed1a4943644540a274cc2d0a12008b394c5a8608
