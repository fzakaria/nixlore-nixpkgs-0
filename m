From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "tiled: 1.11.2 -> 1.11.90", disable auto update
Date: Fri, 15 Aug 2025 07:41:44 +0000
Message-ID: <433572.rc2278469275@nixpkgs.nixlore.dev>
In-Reply-To: <433572.patch.7b5046a88d72@nixpkgs.nixlore.dev>
References: <433572@nixpkgs.nixlore.dev> <433572.patch.7b5046a88d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433572#discussion_r2278469275
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tiled/default.nix b/pkgs/applications/editors/tiled/default.nix
> @@ -28,13 +28,13 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "tiled";
> -  version = "1.11.90";
> +  version = "1.11.2";

```suggestion
  # nixpkgs-update: no auto update
  version = "1.11.2";
```
