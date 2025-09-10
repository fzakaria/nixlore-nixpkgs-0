From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lazyjj: cleanup, 0.5.0 -> 0.6.0
Date: Wed, 10 Sep 2025 02:45:00 +0000
Message-ID: <441579.rc2335357815@nixpkgs.nixlore.dev>
In-Reply-To: <441579.patch.165dbafc0d1b@nixpkgs.nixlore.dev>
References: <441579@nixpkgs.nixlore.dev> <441579.patch.165dbafc0d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441579#discussion_r2335357815
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazyjj/package.nix b/pkgs/by-name/la/lazyjj/package.nix
> @@ -1,41 +1,51 @@
> [...]
> +  # TODO: re-enable when updating to the next stable version
> +  doInstallCheck = false;
>  
> -  meta = with lib; {
> +  meta = {
>      description = "TUI for Jujutsu/jj";
>      homepage = "https://github.com/Cretezy/lazyjj";
> +    changelog = "https://github.com/Cretezy/lazyjj/releases/tag/v${finalAttrs.version}";

This URL doesn't exist. TBH I wouldn't even add this until another release.
