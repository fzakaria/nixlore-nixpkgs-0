From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Fri, 15 Aug 2025 19:37:34 +0000
Message-ID: <432957.r3124920278@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#pullrequestreview-3124920278
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can support structured attributes while keeping `<pkg>.overrideAttrs` unchanged by refactoring `buildenv/builder.pl` to get variables from the JSON file whose path is inside the environment variable [`NIX_ATTRS_JSON_FILE`](https://hydra.nixos.org/build/305054836/download/1/manual/store/derivation/index.html#structured-attrs) if such environment variable is available and nonempty, and falling back to the old behaviour of getting from environment variables of the same names.

Sounds like the right approach. But since you're mentioning `overrideAttrs` explicitly, it sounds like there is *another* way of fixing structuredAttrs support which would not keep `overrideAttrs` the same? Which way would that be?
