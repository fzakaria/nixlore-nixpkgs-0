From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Tue, 16 Dec 2025 00:40:19 +0000
Message-ID: <469437.c3658191896@nixpkgs.nixlore.dev>
In-Reply-To: <469437@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#issuecomment-3658191896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently, `pnpmConfigHook` propagates `pnpm` as a build input. In order to change the version propagated by the hook, you currently need to override its input args, which is quite clunky for such a small feature. Should we just expect `pnpm` to be added to nativeBuildInputs explicitly? That way we can save on the override there and make it potentially more readable.

Yep, the override is very clunky. I would prefer adding pnpm to nativeBuildInputs.
