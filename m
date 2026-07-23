From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] audible-cli: 0.3.3 -> 0.4.0
Date: Thu, 23 Jul 2026 15:13:52 +0000
Message-ID: <544826.rc3639233492@nixpkgs.nixlore.dev>
In-Reply-To: <544826.rc3637975764@nixpkgs.nixlore.dev>
References: <544826@nixpkgs.nixlore.dev> <544826.rc3637975764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544826#discussion_r3639233492
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audible-cli/package.nix b/pkgs/by-name/au/audible-cli/package.nix
> @@ -9,47 +9,44 @@
> [...]
> +      click
> +      httpx
> +      packaging
> +      pillow
> +      questionary
> +      tabulate
> +      toml
> +      tqdm

This PR can just wait until the next staging merge, there is nothing critical here
