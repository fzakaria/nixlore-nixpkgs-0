From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmtcp: unstable-2022-02-28 -> 4.1.0
Date: Fri, 10 Apr 2026 17:25:52 +0000
Message-ID: <490886.rc3065784074@nixpkgs.nixlore.dev>
In-Reply-To: <490886.patch.184dadc4058e@nixpkgs.nixlore.dev>
References: <490886@nixpkgs.nixlore.dev> <490886.patch.184dadc4058e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490886#discussion_r3065784074
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmtcp/package.nix b/pkgs/by-name/dm/dmtcp/package.nix
> @@ -9,33 +9,39 @@
> [...]
> +  version = "4.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "dmtcp";
>      repo = "dmtcp";
> -    rev = "133687764c6742906006a1d247e3b83cd860fa1d";
> -    hash = "sha256-9Vr8IhoeATCfyt7Lp7kYe/7e87mFX9KMNGTqxJgIztE=";
> +    rev = "f3d4be0613143dad7ed03c6410a8618daed303fd";

If there are tagged releases then we should use tags instead of commits.
```suggestion
    tag = finalAttrs.version;
```
