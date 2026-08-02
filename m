From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Sun, 02 Aug 2026 22:57:00 +0000
Message-ID: <545903.rc3700519994@nixpkgs.nixlore.dev>
In-Reply-To: <545903.patch.9ac8839b3b44@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.patch.9ac8839b3b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3700519994
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -913,107 +913,210 @@ stdenv.mkDerivation {
> [...]
> +- `commitBody` (optional) – a string with extra content to be appended to the default commit message (useful for adding changelog links)
> +- `commitMessage` (optional) – a string to use instead of the default commit message
>  
> -    A string containing the canonical attribute path for the package.
> +If the returned list contains exactly one object (e.g. `[{}]`), all values are optional and will be determined automatically.
>  
> -    If present, it will be passed to the update script instead of the attribute path on which the package was discovered during Nixpkgs traversal.
> +### General Purpose Update Scripts

We should also document [update script combinators][1], maybe in a future PR.

[1]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/combinators.nix
