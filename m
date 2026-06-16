From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamlib: update hamlib to version 4.7.1
Date: Tue, 16 Jun 2026 21:09:50 +0000
Message-ID: <528494.rc3424053138@nixpkgs.nixlore.dev>
In-Reply-To: <528494@nixpkgs.nixlore.dev>
References: <528494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528494#discussion_r3424053138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wsjtz/package.nix b/pkgs/by-name/ws/wsjtz/package.nix
> @@ -1,17 +1,18 @@
> [...]
>  
> -    src = fetchzip {
> -      url = "mirror://sourceforge/wsjt-z/Source/wsjtz-${finalAttrs.version}.zip";
> -      hash = "sha256-8PHbBlF0MtIgLn4HCFkbGivy8vBwg7NbvjMLaRj+4nI=";
> +    src = fetchFromGitHub {
> +      owner = "sq9fve";
> +      repo = "wsjt-z";
> +      rev = "v${finalAttrs.version}";

```suggestion
      tag = "v${finalAttrs.version}";
```
