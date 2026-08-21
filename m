From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terragrunt: cleanup and enable tests
Date: Fri, 21 Aug 2026 16:22:15 +0000
Message-ID: <555124.rc3831886661@nixpkgs.nixlore.dev>
In-Reply-To: <555124.rc3831855770@nixpkgs.nixlore.dev>
References: <555124@nixpkgs.nixlore.dev> <555124.rc3831855770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555124#discussion_r3831886661
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
> @@ -1,53 +1,136 @@
> [...]
> +      internal/os/exec/testdata \
> +      internal/tf/testdata \
> +      internal/shell/testdata \
> +      test/fixtures/
> +
> +    # prep directory so git commands during testing will work
> +    git config --global init.defaultBranch master
> +    git config --global user.email "you@example.com"

ty
