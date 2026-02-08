From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passt: 2025_09_19.623dbf6 -> 2026_01_20.386b5f5
Date: Sun, 08 Feb 2026 07:40:41 +0000
Message-ID: <470714.c3866425884@nixpkgs.nixlore.dev>
In-Reply-To: <470714@nixpkgs.nixlore.dev>
References: <470714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470714#issuecomment-3866425884
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge broke `nixosTests.podman` which is now blocking the `nixos-unstable` channel.  (I can reproduce the test timeout locally, bisected to here.) Log:
https://hydra.nixos.org/build/321128202/nixlog/104/tail
