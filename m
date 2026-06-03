From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: (Aarch64) enable to remove -device virtio-gpu-pci
Date: Wed, 03 Jun 2026 10:44:15 +0000
Message-ID: <527160.c4611502751@nixpkgs.nixlore.dev>
In-Reply-To: <527160@nixpkgs.nixlore.dev>
References: <527160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527160#issuecomment-4611502751
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW Here's another alternative PR, much more similar to the previous PR that broke `nixosTests.login`. Since in contrast to this PR, it doesn't add a new option, I slightly prefer it over this one:

- https://github.com/NixOS/nixpkgs/pull/527511
