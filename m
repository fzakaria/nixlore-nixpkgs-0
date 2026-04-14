From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Tue, 14 Apr 2026 22:58:01 +0000
Message-ID: <497465.rc3082993159@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3082993159
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +          --os="*"
> +
> +        # Bun stores one directory per resolved version under .bun/. Canonicalize
> +        # those entries into a stable package-name view before vendoring them.
> +        bun --bun ${./canonicalize-node-modules.ts}
> +
> +        # Rebuild .bin symlinks against the canonicalized .bun layout so the
> +        # vendored node_modules tree keeps deterministic relative targets.

This is water, and it describes absolutely nothing. Please write with your own memory why you added this and what problem it solves. Also, did you at least read what I wrote?
