From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: assert that `env` is an attrset
Date: Fri, 18 Jul 2025 10:17:39 +0000
Message-ID: <426211.c3088933288@nixpkgs.nixlore.dev>
In-Reply-To: <426211@nixpkgs.nixlore.dev>
References: <426211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426211#issuecomment-3088933288
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pinning.

> How did a non-attribute set `env` behave prior to that PR?

Aside from how `env` influences the result derivation arguments, we should also inspect how it behave in `<pkg>.overrideAttrs`.

Update:

Perhaps we need some more tests inside `tests.overriding` to guard those features.
