From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] tyrolienne: 1.2.0 -> 1.2.2
Date: Wed, 03 Jun 2026 10:02:56 +0000
Message-ID: <519132.c4611175813@nixpkgs.nixlore.dev>
In-Reply-To: <519132@nixpkgs.nixlore.dev>
References: <519132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519132#issuecomment-4611175813
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this broke the build because of different rustc version:
https://hydra.nixos.org/build/328944323
