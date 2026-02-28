From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.{initrd-secrets-changing,pulseaudio}: mark broken on aarch64-linux
Date: Sat, 28 Feb 2026 22:17:49 +0000
Message-ID: <495326.c3978137979@nixpkgs.nixlore.dev>
In-Reply-To: <495326@nixpkgs.nixlore.dev>
References: <495326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495326#issuecomment-3978137979
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've marked labeled for backporting as it saves a combined 5 hours of hydra job time per run.

- https://hydra.nixos.org/job/nixos/release-25.11/nixos.tests.initrd-secrets-changing.aarch64-linux
- https://hydra.nixos.org/job/nixos/release-25.11/nixos.tests.pulseaudio.system.aarch64-linux
- https://hydra.nixos.org/job/nixos/release-25.11/nixos.tests.pulseaudio.user.aarch64-linux
- https://hydra.nixos.org/job/nixos/release-25.11/nixos.tests.pulseaudio.systemFull.aarch64-linux
- https://hydra.nixos.org/job/nixos/release-25.11/nixos.tests.pulseaudio.userFull.aarch64-linux
