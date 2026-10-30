From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nezha: 2.4.1 -> 2.6.1
Date: Fri, 30 Oct 2026 19:09:39 +0000
Message-ID: <578681.rc4427543227@nixpkgs.nixlore.dev>
In-Reply-To: <578681.rc4427532855@nixpkgs.nixlore.dev>
References: <578681@nixpkgs.nixlore.dev> <578681.rc4427532855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578681#discussion_r4427543227
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nezha/package.nix b/pkgs/by-name/ne/nezha/package.nix
> @@ -49,13 +49,13 @@ let
> [...]
> +  version = "2.6.1";
>  
>    src = fetchFromGitHub {
>      owner = "nezhahq";
>      repo = "nezha";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-lgt1FJ4JAOzLju46zisup3fI2V0sSWAK0LtSLyssGtY=";
> +    hash = lib.fakeHash;

Oh, I forgot to add it to the commit
