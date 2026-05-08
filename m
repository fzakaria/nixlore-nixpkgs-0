From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immichframe: refactor, add updateScript, and 1.0.29.0 -> 1.0.33.0
Date: Fri, 08 May 2026 14:14:10 +0000
Message-ID: <513463.rc3209233533@nixpkgs.nixlore.dev>
In-Reply-To: <513463.patch.68872307f176@nixpkgs.nixlore.dev>
References: <513463@nixpkgs.nixlore.dev> <513463.patch.68872307f176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513463#discussion_r3209233533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immichframe/package.nix b/pkgs/by-name/im/immichframe/package.nix
> @@ -3,47 +3,29 @@
> [...]
>  
>  let
> -  version = "1.0.29.0";
> +  version = "1.0.33.0";
>    src = fetchFromGitHub {
>      owner = "immichFrame";
>      repo = "immichFrame";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
