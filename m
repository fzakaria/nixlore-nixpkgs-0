From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] top-level/release.nix: use named constituents in aggregates
Date: Mon, 24 Aug 2026 12:11:35 +0000
Message-ID: <555622.c5394998244@nixpkgs.nixlore.dev>
In-Reply-To: <555622@nixpkgs.nixlore.dev>
References: <555622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555622#issuecomment-5394998244
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When evaluating whole nixpkgs:unstable, the time probably didn't go down too much, but RAM usage might have (it's harder to see the usage during previous eval of that jobset).
