From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: 9p -> virtiofs
Date: Thu, 10 Sep 2026 05:06:55 +0000
Message-ID: <552774.c5613482992@nixpkgs.nixlore.dev>
In-Reply-To: <552774@nixpkgs.nixlore.dev>
References: <552774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552774#issuecomment-5613482992
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this thing https://hydra.nixos.org/job/nixpkgs/staging-next/darwin.linux-builder.aarch64-darwin
has been a blocking build for the `nixpkgs-unstable` channel, and this PR made it fail to eval.

My understanding of the discussion is that we should simply remove it from the blockers?
