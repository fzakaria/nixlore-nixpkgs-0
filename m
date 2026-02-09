From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-manager: 1.5.4 -> 1.5.6
Date: Mon, 09 Feb 2026 11:29:38 +0000
Message-ID: <488608.rc2782119907@nixpkgs.nixlore.dev>
In-Reply-To: <488608.patch.0f0fc43444d4@nixpkgs.nixlore.dev>
References: <488608@nixpkgs.nixlore.dev> <488608.patch.0f0fc43444d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488608#discussion_r2782119907
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bs-manager/package.nix b/pkgs/by-name/bs/bs-manager/package.nix
> @@ -20,13 +20,13 @@
>  
>  buildNpmPackage.override { nodejs = nodejs_22; } (finalAttrs: {

BTW it seems like we can remove the nodejs pin I put in place last month (PR: https://github.com/NixOS/nixpkgs/pull/476063)
