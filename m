From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: 2025.12.6 -> 2026.5.3
Date: Sun, 24 May 2026 17:18:03 +0000
Message-ID: <523484.rc3295028002@nixpkgs.nixlore.dev>
In-Reply-To: <523484.patch.8169ae0e9f09@nixpkgs.nixlore.dev>
References: <523484@nixpkgs.nixlore.dev> <523484.patch.8169ae0e9f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523484#discussion_r3295028002
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -46,20 +47,16 @@ let
> [...]
>      inherit meta;
>  
>      src = fetchFromGitHub {
>        owner = "goauthentik";
>        repo = "client-go";
> -      tag = "v3.${version}";
> -      hash = "sha256-+/CfOE2HkBU+ZddvdXGenB/z8xNFk8cujpZpMXyh3cY=";
> +      tag = "v${clientGoVersion}";

Can we now use https://github.com/goauthentik/authentik/tree/main/packages/client-go as the source?
