From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] userhosts: 1.0.0 -> 1.0.1
Date: Tue, 18 Aug 2026 15:37:30 +0000
Message-ID: <553963.rc3805597369@nixpkgs.nixlore.dev>
In-Reply-To: <553963.patch.ca4c742cb2a1@nixpkgs.nixlore.dev>
References: <553963@nixpkgs.nixlore.dev> <553963.patch.ca4c742cb2a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553963#discussion_r3805597369
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/userhosts/package.nix b/pkgs/by-name/us/userhosts/package.nix
> @@ -6,13 +6,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "userhosts";
> -  version = "1.0.0";
> +  version = "1.0.1";

```suggestion
  version = "1.0.1";
  
  strictDeps = true;
  __structuredAttrs = true;
```
