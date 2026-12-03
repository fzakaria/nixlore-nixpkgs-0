From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.104.7 -> 1.106.3
Date: Thu, 03 Dec 2026 07:14:49 +0000
Message-ID: <596873.r6165223570@nixpkgs.nixlore.dev>
In-Reply-To: <596873@nixpkgs.nixlore.dev>
References: <596873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596873#pullrequestreview-6165223570
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We're considering backporting age https://github.com/NixOS/nixpkgs/pull/596128, rage https://github.com/NixOS/nixpkgs/pull/596232, and associated plugins due to added PQC support (protection against "harvest now, decrypt later" attacks). 

This version of tailscale promotes WireGuard handshakes to [ML-KEM-768](https://csrc.nist.gov/pubs/fips/203/final), so it might be worth backporting this as well.

Reviewed-by: ap-1 <ap-1@users.noreply.github.com>
