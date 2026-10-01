From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemc: build with the compiler default C++ standard
Date: Thu, 01 Oct 2026 09:31:34 +0000
Message-ID: <568935.c5928697953@nixpkgs.nixlore.dev>
In-Reply-To: <568935@nixpkgs.nixlore.dev>
References: <568935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568935#issuecomment-5928697953
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures from nixpkgs-review are preexisting

veridian (failing on its own since 2026-09-14 (sv-parser-parser issue)):
  - x86_64-linux: https://hydra.nixos.org/build/345434567
  - aarch64-linux: https://hydra.nixos.org/build/345434566

  librelane (dependency failed on lemon-graph, fixed in https://github.com/NixOS/nixpkgs/pull/568934):
  - x86_64-linux: https://hydra.nixos.org/build/347148345
  - aarch64-linux: https://hydra.nixos.org/build/347148344
  - lemon-graph x86_64-linux: https://hydra.nixos.org/build/347146237
