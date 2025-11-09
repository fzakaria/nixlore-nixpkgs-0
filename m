From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: fix overrideAttrs working as expect with hash
Date: Sun, 09 Nov 2025 08:01:58 +0000
Message-ID: <459487.r3437659851@nixpkgs.nixlore.dev>
In-Reply-To: <459487@nixpkgs.nixlore.dev>
References: <459487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459487#pullrequestreview-3437659851
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current changes would prevent overriding with `hash` when `fetchur` has been called with `sha256`.

How about making only `hash` overridiable?

The suggested changes are tested locally with `ci/eval` and remote builders, and the changed packages are only test cases.
