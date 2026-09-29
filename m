From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot*: fix build
Date: Tue, 29 Sep 2026 06:07:29 +0000
Message-ID: <568125.c5884676927@nixpkgs.nixlore.dev>
In-Reply-To: <568125@nixpkgs.nixlore.dev>
References: <568125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568125#issuecomment-5884676927
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only really tested `ubootRaspberryPiAarch64 --argstr system aarch64-linux`, but there are many aarch64 Hydra builds which should get fixed by this: https://hydra.nixos.org/eval/1829593?filter=uboot&compare=1829499
