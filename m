From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] empty-epsilon: fix serious-proton build by downgrading glm
Date: Sun, 02 Nov 2025 01:20:10 +0000
Message-ID: <457562.rc2484048040@nixpkgs.nixlore.dev>
In-Reply-To: <457562.patch.9442012bcbe0@nixpkgs.nixlore.dev>
References: <457562@nixpkgs.nixlore.dev> <457562.patch.9442012bcbe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457562#discussion_r2484048040
X-GitHub-Login: emilazy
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

https://github.com/NixOS/nixpkgs/blob/2bc291770f4ac88224e6c211d341899a00fee472/pkgs/README.md#overrideattrs-and-overridepythonattrs
