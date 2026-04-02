From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinit: refactor to allow darwin builds
Date: Thu, 02 Apr 2026 12:18:34 +0000
Message-ID: <505658.rc3027706689@nixpkgs.nixlore.dev>
In-Reply-To: <505658.rc3026878163@nixpkgs.nixlore.dev>
References: <505658@nixpkgs.nixlore.dev> <505658.rc3026878163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505658#discussion_r3027706689
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zinit/package.nix b/pkgs/by-name/zi/zinit/package.nix
> @@ -51,20 +58,21 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>    passthru = {
>      updateScript = nix-update-script { };
>    };
>  
>    meta = {
>      homepage = "https://github.com/zdharma-continuum/zinit";
>      description = "Flexible zsh plugin manager";
> +    changelog = "https://github.com/zdharma-continuum/zinit/blob/v${finalAttrs.version}/doc/CHANGELOG.md";

Thanks, actually way smarter this way!
