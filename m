From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 04 Aug 2025 10:45:23 +0000
Message-ID: <430180.rc2251110126@nixpkgs.nixlore.dev>
In-Reply-To: <430180@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2251110126
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-bd/package.nix b/pkgs/by-name/zs/zsh-bd/package.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation {
>    '';
>  
>    meta = {
> -    description = "Jump back to a specific directory, without doing `cd ../../..`";
> +    description = "Jump back to a specific directory, without doing `cd`";

This should be reverted, I think.
