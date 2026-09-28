From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Mon, 28 Sep 2026 15:12:30 +0000
Message-ID: <567803.rc4123829618@nixpkgs.nixlore.dev>
In-Reply-To: <567803.patch.7c280f091ae8@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.patch.7c280f091ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4123829618
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -1,561 +1,45 @@
> [...]
> +### Live preview
> 
> -   ```ShellSession
> -   $ cd doc
> -   $ echo "use nix" > .envrc
> -   $ direnv allow
> -   ```
> +Run [`devmode`](../pkgs/by-name/de/devmode/README.md) for a live preview while editing the manual.

Here's a bit of a risk loosing the context that `devmode` only runs in that shell. Would be great to clarify it.

(btw I agree with ditching the `direnv` instruction)
