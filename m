From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: Enable full LTO for release profile
Date: Tue, 23 Sep 2025 10:32:23 +0000
Message-ID: <445322.c3323407596@nixpkgs.nixlore.dev>
In-Reply-To: <445322@nixpkgs.nixlore.dev>
References: <445322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445322#issuecomment-3323407596
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco I've definitely seen a small performance boost across the Rust projects where this has been enabled (for instance; Garage, Cloud Hypervisor and Vector) - the build time increase is a marginal tradeoff for that and also the decrease in binary size.

You can also find these options enabled in other Nix projects such as the new `nixos-init` and `hydra-queue-runner`.
