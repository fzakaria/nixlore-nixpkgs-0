From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2025 -> 2025-1
Date: Mon, 12 Jan 2026 18:01:34 +0000
Message-ID: <474227.rc2683322070@nixpkgs.nixlore.dev>
In-Reply-To: <474227.patch.82fdfb5692c1@nixpkgs.nixlore.dev>
References: <474227@nixpkgs.nixlore.dev> <474227.patch.82fdfb5692c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474227#discussion_r2683322070
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
> @@ -21,13 +22,39 @@
>  }:
>  
>  let
> -  vampire' = vampire.overrideAttrs (_: {
> +  java = openjdk21;
> +
> +  polyml' = polyml.overrideAttrs {

I see this is required for building, a comment would be nice here too.
There are already multiple versions of `polyml` inside nixpkgs (5.6, 5.7, 5.9), I'm wondering if we could use one of them, or add a new version there.
