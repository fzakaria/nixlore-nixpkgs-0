From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2025 -> 2025-1
Date: Tue, 13 Jan 2026 09:02:21 +0000
Message-ID: <474227.rc2685508410@nixpkgs.nixlore.dev>
In-Reply-To: <474227.rc2683322070@nixpkgs.nixlore.dev>
References: <474227@nixpkgs.nixlore.dev> <474227.rc2683322070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474227#discussion_r2685508410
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

If it has isabelle specific patches, then we probably shouldn't add it as a top level package and keep it as is, thanks!
