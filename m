From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fladder: 0.10.3 -> 0.11.0
Date: Sat, 05 Sep 2026 16:30:54 +0000
Message-ID: <558118.rc3941259618@nixpkgs.nixlore.dev>
In-Reply-To: <558118.patch.950673c912af@nixpkgs.nixlore.dev>
References: <558118@nixpkgs.nixlore.dev> <558118.patch.950673c912af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558118#discussion_r3941259618
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
> @@ -88,15 +88,15 @@ let
>      passthru.updateScript = ./update.sh;
>  
>      meta = {
> -      description = "Simple Jellyfin Frontend built on top of Flutter";
> +      description = "A cross-platform Jellyfin Frontend built on top of Flutter.";

```suggestion
      description = "A cross-platform Jellyfin Frontend built on top of Flutter";
```
