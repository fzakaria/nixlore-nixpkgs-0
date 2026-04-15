From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Wed, 15 Apr 2026 07:51:41 +0000
Message-ID: <497465.rc3084833494@nixpkgs.nixlore.dev>
In-Reply-To: <497465.rc3082993159@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.rc3082993159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3084833494
X-GitHub-Login: yzhou216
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

> @yzhou216 asked me to spend significant time trying to make it work

Do you mean that the LLM you are using spent a significant time?

No offense, I think people here who have reviewed this PR also spent a significant amount of time.  I'm fine with LLM usage, but it's a bit unfair that we are using manpower to review and just getting bot replies from you.
