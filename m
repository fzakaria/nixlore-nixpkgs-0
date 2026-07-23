From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: extract shared builder, init at 1.92.144
Date: Thu, 23 Jul 2026 16:47:59 +0000
Message-ID: <540488.rc3639858527@nixpkgs.nixlore.dev>
In-Reply-To: <540488.rc3639155234@nixpkgs.nixlore.dev>
References: <540488@nixpkgs.nixlore.dev> <540488.rc3639155234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540488#discussion_r3639858527
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
> @@ -94,6 +100,42 @@ let
>      escapeShellArg
>      ;
>  
> +  # Flavor-specific naming stems. browser follows the historical Brave layout;
> +  # origin uses a parallel tree under /opt/brave.com/brave-origin/.
> +  flavorData = {

flavor params are now supplied from `default.nix` instead of being hardcoded.
