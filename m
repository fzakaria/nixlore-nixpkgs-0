From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] private-gpt: drop
Date: Mon, 28 Jul 2025 18:16:27 +0000
Message-ID: <429137.rc2237500086@nixpkgs.nixlore.dev>
In-Reply-To: <429137.rc2237494518@nixpkgs.nixlore.dev>
References: <429137@nixpkgs.nixlore.dev> <429137.rc2237494518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429137#discussion_r2237500086
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/private-gpt/default.nix b/pkgs/development/python-modules/private-gpt/default.nix
> @@ -1,112 +0,0 @@
> [...]
> -  pyyaml,
> -  transformers,
> -  watchdog,
> -
> -  # optional-dependencies
> -  python,
> -  huggingface-hub,
> -  gradio,

I don't think there are, here's the PR I made last year to add it: https://github.com/NixOS/nixpkgs/pull/305586
