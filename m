From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages: Plasma 6.4.4 -> 6.4.5
Date: Tue, 09 Sep 2025 14:46:40 +0000
Message-ID: <441425.rc2333892988@nixpkgs.nixlore.dev>
In-Reply-To: <441425.patch.483208ee9c45@nixpkgs.nixlore.dev>
References: <441425@nixpkgs.nixlore.dev> <441425.patch.483208ee9c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441425#discussion_r2333892988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/marble/default.nix b/pkgs/kde/gear/marble/default.nix
> @@ -21,6 +21,10 @@
>  mkKdeDerivation {
>    pname = "marble";
>  
> +  # breaks with split outputs
> +  # FIXME: track this down
> +  outputs = [ "out" ];

Breaks as in build time or runtime? At least buildtime wise I cannot reproduce this when picking the commit onto master
