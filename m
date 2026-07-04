From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widelands: 1.3 -> 1.3.1
Date: Sat, 04 Jul 2026 20:45:21 +0000
Message-ID: <492904.c4883755716@nixpkgs.nixlore.dev>
In-Reply-To: <492904@nixpkgs.nixlore.dev>
References: <492904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492904#issuecomment-4883755716
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone happen to know why widelands is not being built? https://hydra.nixos.org/eval/1826780?filter=widelands&compare=1826694&full=#tabs-still-succeed -- it seems missing in hydra.

Additionally, when built, it does not run:

$ widelands 
widelands: error while loading shared libraries: libX11.so.6: cannot open shared object file: No such file or directory

`nixpkgs: github:NixOS/nixpkgs/714a5f8c4ead6b31148d829288440ed033ccc041?narHash=sha256-ZeRxu4yn6shd3SNF5ZUQb4r7BaVo1zBKMjRhfoNSBmw%3D (2026-06-27 04:42:06)`
