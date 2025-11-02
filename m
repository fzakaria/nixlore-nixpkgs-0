From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] empty-epsilon: fix serious-proton build by downgrading glm
Date: Sun, 02 Nov 2025 15:36:29 +0000
Message-ID: <457562.rc2484871234@nixpkgs.nixlore.dev>
In-Reply-To: <457562.rc2484048040@nixpkgs.nixlore.dev>
References: <457562@nixpkgs.nixlore.dev> <457562.rc2484048040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457562#discussion_r2484871234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/empty-epsilon/package.nix b/pkgs/by-name/em/empty-epsilon/package.nix
> @@ -14,7 +14,22 @@
>  }:
>  
>  let
> -  version = {
> +  glm' = glm.overrideAttrs (

I didn't help that when opening the link in a new tab I end up at the sources headline 😅
