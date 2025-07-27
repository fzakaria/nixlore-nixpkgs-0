From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtgreet: 2.0.3.95 -> 2.0.4
Date: Sun, 27 Jul 2025 13:26:42 +0000
Message-ID: <428664.rc2233983278@nixpkgs.nixlore.dev>
In-Reply-To: <428664.rc2233877663@nixpkgs.nixlore.dev>
References: <428664@nixpkgs.nixlore.dev> <428664.rc2233877663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428664#discussion_r2233983278
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/greetd/qtgreet.nix b/pkgs/applications/display-managers/greetd/qtgreet.nix
> @@ -17,7 +17,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "qtgreet";
> -  version = "2.0.3.95";
> +  version = "2.0.4";

On second look, there doesn't even seem to be a 2.0.4 tag on the upstream repo?

Edit: never mind, I was confused by the GitHub repo, the tag does exist on GitLab
