From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocq-mcp: init at 0.3.1-unstable-2026-07-21; python3Packages.pytanque: init at 0.2.2
Date: Sun, 19 Jul 2026 00:03:15 +0000
Message-ID: <542647.rc3609453576@nixpkgs.nixlore.dev>
In-Reply-To: <542647.patch.32311e8bc806@nixpkgs.nixlore.dev>
References: <542647@nixpkgs.nixlore.dev> <542647.patch.32311e8bc806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542647#discussion_r3609453576
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rocq-mcp/package.nix b/pkgs/by-name/ro/rocq-mcp/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    python3Packages.pytest-asyncio
> +  ];
> +
> +  # The Rocq stdlib is a separate library since Rocq 9.0. As a checkInput, the
> +  # coq setup hook adds it to ROCQPATH so `From Stdlib Require Import ...`
> +  # resolves for both coqc and pet.
> +  checkInputs = [ coqPackages.stdlib ];
> +

```suggestion

env.MINIF2F_WORKSPACE = "${minif2f}";

```
