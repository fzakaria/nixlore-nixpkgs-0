From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] markdownlint-cli2: modernize
Date: Sun, 26 Jul 2026 23:11:09 +0000
Message-ID: <546104.rc3653654001@nixpkgs.nixlore.dev>
In-Reply-To: <546104.rc3653630662@nixpkgs.nixlore.dev>
References: <546104@nixpkgs.nixlore.dev> <546104.rc3653630662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546104#discussion_r3653654001
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/markdownlint-cli2/package.nix b/pkgs/by-name/ma/markdownlint-cli2/package.nix
> @@ -39,7 +38,7 @@ buildNpmPackage rec {
>    };
>  
>    meta = {
> -    changelog = "https://github.com/DavidAnson/markdownlint-cli2/blob/v${version}/CHANGELOG.md";
> +    changelog = "https://github.com/DavidAnson/markdownlint-cli2/blob/v${finalAttrs.version}/CHANGELOG.md";

No. If you override src this will break.
