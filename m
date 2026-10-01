From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sv-lang: 11.0 -> 12.0
Date: Thu, 01 Oct 2026 08:09:44 +0000
Message-ID: <568778.c5927434517@nixpkgs.nixlore.dev>
In-Reply-To: <568778@nixpkgs.nixlore.dev>
References: <568778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568778#issuecomment-5927434517
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All failures seem to be preexisting on hydra:

  x86_64-linux
  - fusesoc: https://hydra.nixos.org/build/347105524 (dependency failed: verilator https://hydra.nixos.org/build/347291448)
  - openroad: https://hydra.nixos.org/build/347176468 (dependency failed: lemon-graph https://hydra.nixos.org/build/347146237)
  - librelane: https://hydra.nixos.org/build/347148345 (dependency failed: lemon-graph https://hydra.nixos.org/build/347146237)

  aarch64-linux
  - fusesoc: https://hydra.nixos.org/build/347105527 (dependency failed: verilator https://hydra.nixos.org/build/347291446)
  - openroad: https://hydra.nixos.org/build/347176447 (dependency failed: lemon-graph https://hydra.nixos.org/build/347146238)
  - librelane: https://hydra.nixos.org/build/347148344 (dependency failed: lemon-graph https://hydra.nixos.org/build/347146238)

  aarch64-darwin
  - openroad: https://hydra.nixos.org/build/347176472. It fails in its own build, and it also failed in the earlier evaluation
    (https://hydra.nixos.org/build/346765664).
