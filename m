From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: 0.1.4 -> 0.2.1
Date: Mon, 13 Jul 2026 12:09:21 +0000
Message-ID: <539100.c4957776948@nixpkgs.nixlore.dev>
In-Reply-To: <539100@nixpkgs.nixlore.dev>
References: <539100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539100#issuecomment-4957776948
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also tested on Linux via OrbStack:

- environment: `nixos/nix:latest` Docker container on OrbStack, `linux/arm64` / `aarch64-linux`
- command: `nix-build -A age-plugin-se --no-out-link --option sandbox false`
- result: built `/nix/store/qazsw6niv1c79x5j5f20nxnr2cdvk1jq-age-plugin-se-0.2.1`

I updated the PR checklist to mark `aarch64-linux` as built. I left `x86_64-linux` unchecked because I did not run that platform locally.

AI disclosure: prepared with assistance from OpenAI Codex (GPT-5).
