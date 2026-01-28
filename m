From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 2.4.1 -> 2.5.2
Date: Wed, 28 Jan 2026 01:16:46 +0000
Message-ID: <484507.rc2734456223@nixpkgs.nixlore.dev>
In-Reply-To: <484507.patch.e447f6c2393f@nixpkgs.nixlore.dev>
References: <484507@nixpkgs.nixlore.dev> <484507.patch.e447f6c2393f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484507#discussion_r2734456223
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -115,27 +115,27 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "immich";
> -  version = "2.4.1";
> +  version = "2.5.0";

```suggestion
  version = "2.5.1";
```
