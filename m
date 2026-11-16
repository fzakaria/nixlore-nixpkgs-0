From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: expose frontend, add updateScript; 28.3.0 -> 28.4.0
Date: Mon, 16 Nov 2026 14:28:29 +0000
Message-ID: <588977.rc4586995106@nixpkgs.nixlore.dev>
In-Reply-To: <588977.rc4585562216@nixpkgs.nixlore.dev>
References: <588977@nixpkgs.nixlore.dev> <588977.rc4585562216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588977#discussion_r4586995106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
> @@ -114,13 +83,49 @@ buildGo127Module (finalAttrs: {
>    '';
>  
>    passthru = {
> +    frontend = stdenv.mkDerivation (finalFrontendAttrs: {

 Can we do this somehow in another way using finalAttrs? I think that pattern is not great and I would like to avoid it here.
