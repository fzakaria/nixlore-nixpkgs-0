From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Write all pam.d config in a single derivation
Date: Mon, 22 Jun 2026 04:17:45 +0000
Message-ID: <525102.c4764741251@nixpkgs.nixlore.dev>
In-Reply-To: <525102@nixpkgs.nixlore.dev>
References: <525102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525102#issuecomment-4764741251
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this through profiling my own NixOS configuration.

> causing a significant performance problem

Non-performant Nix code is pervasive in nixpkgs, and not everything needs to have huge impacts to be worthwhile.
Many tiny improvements add up.

this is not just eval performance: Scheduling a bunch of small builds is also not free.
