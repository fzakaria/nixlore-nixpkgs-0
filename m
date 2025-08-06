From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert ".devcontainer: nixfmt-rfc-style -> nixfmt"
Date: Wed, 06 Aug 2025 19:41:24 +0000
Message-ID: <431258.c3161368244@nixpkgs.nixlore.dev>
In-Reply-To: <431258@nixpkgs.nixlore.dev>
References: <431258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431258#issuecomment-3161368244
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We will only find out if somebody actually uses this thing. With `nixfmt`, the failure-mode will be much more confusing, because it would result in wrong formatting. With `nixfmt-rfc-style` the failure mode, once this attribute is removed, will be much more obvious - and once somebody hits this, we can fix it.

Thus, I'm merging this to be on the safe side.
