From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glabels-qt: 0-unstable-2025-12-03 -> 3.99-unstable-2026-05-24 (and add qrencode)
Date: Thu, 10 Sep 2026 13:37:50 +0000
Message-ID: <555360.rc3979642200@nixpkgs.nixlore.dev>
In-Reply-To: <555360.patch.cc8c3f1522e3@nixpkgs.nixlore.dev>
References: <555360@nixpkgs.nixlore.dev> <555360.patch.cc8c3f1522e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555360#discussion_r3979642200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glabels-qt/package.nix b/pkgs/by-name/gl/glabels-qt/package.nix
> @@ -8,13 +8,13 @@
> [...]
> +  version = "0-unstable-2026-05-24";
>  
>    src = fetchFromGitHub {
>      owner = "j-evins";
>      repo = "glabels-qt";
> -    tag = "3.99-master602";
> -    hash = "sha256-7MQufoU1GBvmZd8FRn331/PwmwQMuZeuFKQqViRI754=";
> +    tag = "3.99-master638";

I would vouch for setting the version to this tag instead. That also makes updates easier.
