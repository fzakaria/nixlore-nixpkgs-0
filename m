From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] turtle-build: 0.4.9 -> 0.5.1
Date: Fri, 18 Sep 2026 17:24:08 +0000
Message-ID: <563837.c5733661977@nixpkgs.nixlore.dev>
In-Reply-To: <563837@nixpkgs.nixlore.dev>
References: <563837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563837#issuecomment-5733661977
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this broke the build, probably because the rustc version differs:
https://hydra.nixos.org/build/345895350/step/2/log/tail
