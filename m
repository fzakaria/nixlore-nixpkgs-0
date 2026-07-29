From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] uhd: 4.9.0.1 -> 4.10.0.0
Date: Wed, 29 Jul 2026 18:26:37 +0000
Message-ID: <547121.c5121918560@nixpkgs.nixlore.dev>
In-Reply-To: <547121@nixpkgs.nixlore.dev>
References: <547121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547121#issuecomment-5121918560
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, you're right, that is rough. i'm very confused, however. it seems like they're all stemming from `soapyuhd`, ~~and that's already failing on master. i'm not sure why it's not showing on hydra (https://hydra.nixos.org/job/nixpkgs/unstable/soapyuhd.x86_64-linux), but `nix-build -A soapyuhd` fails on current `master` and `nixpkgs-unstable` with those same errors for me. i'm very confused…~~ (resolved in following comments)
