From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: use `__structuredAttrs = true` and pass `curlOptsList` and `sparseCheckout` as lists
Date: Wed, 26 Nov 2025 08:32:21 +0000
Message-ID: <464475.c3580111713@nixpkgs.nixlore.dev>
In-Reply-To: <464475@nixpkgs.nixlore.dev>
References: <464475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464475#issuecomment-3580111713
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mentioned a potential CPU time regression introduced in Nix 2.32.2 and remediated in Nix 2.32.3. We need local benchmark with Nix 2.32.3 to see if this PR is affected, and hopefully someone could help bump Nixpkgs's Nix version to 2.32.3.

Nixpkgs CI is running Nix 2.32.4 since yesterday.
