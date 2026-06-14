From: "d18g" <d18g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Module system types.attrTag implement declaration info in options
Date: Sun, 14 Jun 2026 06:42:21 +0000
Message-ID: <531031.rc3409133194@nixpkgs.nixlore.dev>
In-Reply-To: <531031.rc3408533046@nixpkgs.nixlore.dev>
References: <531031@nixpkgs.nixlore.dev> <531031.rc3408533046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531031#discussion_r3409133194
X-GitHub-Login: d18g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix

AFAICT it already works correctly no need to change.
This is due to the fact that the attr-values of an `attrTag` must be themselves options, and as such will be queried for their sub-options by `lib.optionsAttrSetToDocList'`
