From: "karaolidis" <karaolidis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: expose frontend, add updateScript; 28.3.0 -> 28.4.0
Date: Mon, 16 Nov 2026 14:45:04 +0000
Message-ID: <588977.rc4587186818@nixpkgs.nixlore.dev>
In-Reply-To: <588977.rc4585562216@nixpkgs.nixlore.dev>
References: <588977@nixpkgs.nixlore.dev> <588977.rc4585562216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588977#discussion_r4587186818
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
> @@ -114,13 +83,49 @@ buildGo127Module (finalAttrs: {
>    '';
>  
>    passthru = {
> +    frontend = stdenv.mkDerivation (finalFrontendAttrs: {

How's the version I just pushed, with `frontend` as a top-level attr?
