From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsUnfree: init
Date: Mon, 29 Sep 2025 15:57:11 +0000
Message-ID: <435082.c3347810335@nixpkgs.nixlore.dev>
In-Reply-To: <435082@nixpkgs.nixlore.dev>
References: <435082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435082#issuecomment-3347810335
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Considering that we have other similar non-compliant/lazy/redundant package sets

That's the point - we don't. We don't have any similarly simple other package sets. *every* other package set in stage.nix or variants.nix has at least a little bit of logic or composition. The proposal here adds another layer - it's essentially just an alias for a single thing. That's a meaningful difference. You need to know about exactly the same kind of things to use either `config.allowUnfree` directly or to use `pkgsUnfree`.
