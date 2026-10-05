From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: convert commandLineArgs usage from warning to throw
Date: Mon, 05 Oct 2026 01:45:48 +0000
Message-ID: <570229.rc4180166040@nixpkgs.nixlore.dev>
In-Reply-To: <570229.patch.f6ba1eb50cba@nixpkgs.nixlore.dev>
References: <570229@nixpkgs.nixlore.dev> <570229.patch.f6ba1eb50cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570229#discussion_r4180166040
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -28,7 +28,7 @@
>  
>    withAppleEmojis ? false,
>  }:
> -assert lib.warnIf (commandLineArgs != "")
> +assert lib.throwIf (commandLineArgs != "")
>    "`commandLineArgs` has been deprecated and will be removed in the future. Consider creating a wrapper script or a desktop entry with your desired flags."

This message should be updated, surely.
