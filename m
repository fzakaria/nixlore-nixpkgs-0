From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Mon, 28 Sep 2026 13:02:03 +0000
Message-ID: <567803.rc4122437792@nixpkgs.nixlore.dev>
In-Reply-To: <567803.patch.7c280f091ae8@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.patch.7c280f091ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4122437792
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -152,27 +156,6 @@ Watermelon
> [...]
> -  Examples:
> -
> -  * doc/stdenv: update the kernel config documentation to use `nix-shell`
> -  * doc/getting-started: add information about `nix-update-script`
> -
> -    Closes #216321.
> -
> -- If the commit contains more than just documentation changes, follow the commit message format relevant for the rest of the changes.

I can't speak for whether the docs team agree with this, but historically the "top-level" contributing guide's commit conventions section deliberately defers to more specific commit conventions in topic-specific READMEs. E.g., `pkgs` has slightly different conventions to `nixos`. Personally, I assume we don't want to change that unless there is truly nothing specific to the docs that's different to the general rules.
