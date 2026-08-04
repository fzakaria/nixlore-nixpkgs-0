From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Tue, 04 Aug 2026 22:44:44 +0000
Message-ID: <545903.rc3716695300@nixpkgs.nixlore.dev>
In-Reply-To: <545903.rc3700519994@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.rc3700519994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3716695300
X-GitHub-Login: doronbehar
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

> We should also document [update script combinators](https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/combinators.nix?rgh-link-date=2026-08-02T22%3A57%3A00Z), maybe in a future PR.

I added a placeholder header for it.
