From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Janet: Prototype setup hooks and bundles
Date: Fri, 10 Jul 2026 05:11:04 +0000
Message-ID: <540208.rc3556506571@nixpkgs.nixlore.dev>
In-Reply-To: <540208.patch.396e717498a5@nixpkgs.nixlore.dev>
References: <540208@nixpkgs.nixlore.dev> <540208.patch.396e717498a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540208#discussion_r3556506571
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/janet/spork.nix b/pkgs/development/interpreters/janet/spork.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "janet-lang";
> +    repo = "spork";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-aAM9USwh3ZifupHVPqu/aFyaLrTGlYnzV/88RDkpLjE=";
> +  };
> +
> +  meta = {
> +    description = "Various Janet utility modules - the official \"Contrib\" library. ";

The `description` string has a trailing whitespace before the closing quote, which tends to show up in generated metadata and diffs. Trimming it keeps meta strings clean and consistent.
