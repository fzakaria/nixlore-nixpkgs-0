From: "palontologist" <palontologist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-native linux-tkg patch/preset integration for gaming/performance kernels
Date: Thu, 03 Dec 2026 05:06:02 +0000
Message-ID: <596912.c7368373450@nixpkgs.nixlore.dev>
In-Reply-To: <596912@nixpkgs.nixlore.dev>
References: <596912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596912#issuecomment-7368373450
X-GitHub-Login: palontologist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I started an external MVP flake (https://github.com/palontologist/nix-tkg) and added a draft nixpkgs-style `linux-tkg` kernel variant (pinned linux 6.18.2 + linux-tkg rev `0232433f9cdb7aa757fc238a83acd14377e4ff30`, with BORE/EEVDF-tkg presets). \n\nI can prepare a small, scoped PR if maintainers confirm the preferred path (external flake/docs only vs. a narrow nixpkgs kernel variant with a committed maintainer). Full customization.cfg parity/PGO/BOLT seems better left to the external flake.
