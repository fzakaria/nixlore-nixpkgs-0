From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "treewide: drop usage of nixfmt-rfc-style alias"
Date: Thu, 14 Aug 2025 07:54:25 +0000
Message-ID: <433437.c3187352838@nixpkgs.nixlore.dev>
In-Reply-To: <433437@nixpkgs.nixlore.dev>
References: <433437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433437#issuecomment-3187352838
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah.. _that_ was the change we made about update scripts. So in fact, we should **not** keep `nixfmt` in these shebangs, but also not `nixfmt-rfc-style`. We should remove either, similar to [b68cc63](https://github.com/NixOS/nixpkgs/commit/b68cc636d3d150925699486e3122a1d8da4e4984).

Done in #433588.
