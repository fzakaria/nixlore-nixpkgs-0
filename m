From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: document when newer builtins become usable
Date: Wed, 01 Jul 2026 09:26:03 +0000
Message-ID: <537279.rc3504733853@nixpkgs.nixlore.dev>
In-Reply-To: <537279.patch.143f125da8f3@nixpkgs.nixlore.dev>
References: <537279@nixpkgs.nixlore.dev> <537279.patch.143f125da8f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537279#discussion_r3504733853
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/newer-builtins.section.md b/doc/functions/newer-builtins.section.md
> @@ -0,0 +1,39 @@
> [...]
> +  addOne = builtins.addOne or (x: x + 1); # implementation without new builtins
> +}
> +```
> +
> +Even when a builtin may be used directly, try to use the applicable `lib` function instead when available.
> +Using `lib` functions makes it much easier to evolve their functionality over time, because they are not bound to Nix's strict backwards compatibility policy.
> +
> +<!--## Builtins From Alternate Nix Implementations {#sec-nix-fork-builtins}

This should belong into the PR description as motivation or a tracking issue.
