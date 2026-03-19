From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Thu, 19 Mar 2026 08:03:03 +0000
Message-ID: <478109.c4088461308@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#issuecomment-4088461308
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisection is telling me that 23f1e6370d1edf6b3b44bbe5f244b878c02c64b1 broke manual build, e.g. `nix build -f nixos/release.nix manual.x86_64-linux`
https://github.com/NixOS/nixpkgs/actions/runs/23282868559/job/67699910130?pr=497493
