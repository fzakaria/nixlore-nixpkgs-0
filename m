From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-sqop: update homepage
Date: Sun, 14 Dec 2025 23:52:04 +0000
Message-ID: <470878.rc2617609123@nixpkgs.nixlore.dev>
In-Reply-To: <470878.patch.612883952546@nixpkgs.nixlore.dev>
References: <470878@nixpkgs.nixlore.dev> <470878.patch.612883952546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470878#discussion_r2617609123
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-sqop/package.nix b/pkgs/by-name/se/sequoia-sqop/package.nix
> @@ -51,7 +51,7 @@ rustPlatform.buildRustPackage rec {
>  
>    meta = {
>      description = "Implementation of the Stateless OpenPGP Command Line Interface using Sequoia";
> -    homepage = "https://docs.sequoia-pgp.org/sqop/";
> +    homepage = "https://docs.rs/sequoia-sop";

The new homepage URL points to docs.rs/sequoia-sop, but docs.rs is specifically for Rust crate documentation. For a package homepage in Nixpkgs, it's typically more appropriate to link to the project's main website or repository rather than API documentation. Consider using the GitLab repository URL (https://gitlab.com/sequoia-pgp/sequoia-sop) or the main Sequoia project page instead. If the old URL (https://docs.sequoia-pgp.org/sqop/) is no longer valid, the repository URL would be a better choice for the homepage field.
```suggestion
    homepage = "https://gitlab.com/sequoia-pgp/sequoia-sop";
```
