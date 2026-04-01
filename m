From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] base91: 0.1.0 -> 0.3.2
Date: Wed, 01 Apr 2026 08:57:17 +0000
Message-ID: <504523.rc3020736704@nixpkgs.nixlore.dev>
In-Reply-To: <504523.patch.81d01f3e6c99@nixpkgs.nixlore.dev>
References: <504523@nixpkgs.nixlore.dev> <504523.patch.81d01f3e6c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504523#discussion_r3020736704
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/base91/package.nix b/pkgs/by-name/ba/base91/package.nix
> @@ -1,38 +1,50 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "douzebis";
>      repo = "base91";
> -    rev = "v${finalAttrs.version}";
> -    hash = "sha256-Lx569OtNU0z884763FSByH0yXIq6GzeXyp5NVvMejco="; # update as needed
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-aul68hDvEriSOUAutJkboeP7rzLcZGC7va39GVqKmig=";

PR description/title say the update is to the Rust CLI v0.2.1, but this derivation sets `version = "0.2.2"` (and fetches tag v0.2.2). Please align the version with the PR metadata, or update the PR description/title/test plan to match the packaged version.
