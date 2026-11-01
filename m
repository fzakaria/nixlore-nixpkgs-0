From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden-cli: manually prune deps
Date: Sun, 01 Nov 2026 22:04:31 +0000
Message-ID: <581914.rc4437544850@nixpkgs.nixlore.dev>
In-Reply-To: <581914.patch.e2a208698fef@nixpkgs.nixlore.dev>
References: <581914@nixpkgs.nixlore.dev> <581914.patch.e2a208698fef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581914#discussion_r4437544850
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
> @@ -28,7 +28,7 @@ buildNpmPackage (finalAttrs: {
>      rm -r bitwarden_license
>    '';
>  
> -  nodejs = nodejs_22;
> +  nodejs = nodejs;

buildNpmPackage uses the default nodejs derivation anyway. I guess you could just drop this altogether
