From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] empty-epsilon: fix serious-proton build by downgrading glm
Date: Sun, 02 Nov 2025 04:05:07 +0000
Message-ID: <457562.rc2484174953@nixpkgs.nixlore.dev>
In-Reply-To: <457562.rc2484048040@nixpkgs.nixlore.dev>
References: <457562@nixpkgs.nixlore.dev> <457562.rc2484048040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457562#discussion_r2484174953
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

It’s not Python‐specific; `.overridePythonAttrs` is just the Python builder’s `.overrideAttrs`‐equivalent.
