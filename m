From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sink-rotate: update src and accept upstream versioning
Date: Fri, 12 Jun 2026 21:00:39 +0000
Message-ID: <520113.rc3406217450@nixpkgs.nixlore.dev>
In-Reply-To: <520113.patch.f42490dc69e2@nixpkgs.nixlore.dev>
References: <520113@nixpkgs.nixlore.dev> <520113.patch.f42490dc69e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520113#discussion_r3406217450
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sink-rotate/package.nix b/pkgs/by-name/si/sink-rotate/package.nix
> @@ -5,22 +5,20 @@
> [...]
>  }:
> -let
> -  version = "2.3.0";
> -in
>  rustPlatform.buildRustPackage {
>    pname = "sink-rotate";
> -  inherit version;
> +  version = "0-unstable-2026-05-14";

The [guideline](https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning) is to put the latest release before unstable, `0` is used when there are no releases.
```suggestion
  version = "2.3.0-unstable-2026-05-14";
```
