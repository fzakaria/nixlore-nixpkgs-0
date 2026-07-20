From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mopidy: 3.4.2 -> 4.0.5
Date: Mon, 20 Jul 2026 11:23:29 +0000
Message-ID: <543550.rc3613883101@nixpkgs.nixlore.dev>
In-Reply-To: <543550.patch.97a946249758@nixpkgs.nixlore.dev>
References: <543550@nixpkgs.nixlore.dev> <543550.patch.97a946249758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543550#discussion_r3613883101
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/spotify.nix b/pkgs/applications/audio/mopidy/spotify.nix
> @@ -8,17 +8,20 @@
>  
>  pythonPackages.buildPythonApplication (finalAttrs: {
>    pname = "mopidy-spotify";
> -  version = "5.0.0a3";
> +  version = "5.0.0";

(I verified that `5.0.0` is a newer release than `5.0.0a3`, I suppose this project has the convention that `a` means “alpha”.)
