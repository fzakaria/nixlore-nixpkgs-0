From: "JeffDess" <JeffDess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openconnect: add update script
Date: Sat, 17 Jan 2026 15:51:06 +0000
Message-ID: <480375.rc2701235096@nixpkgs.nixlore.dev>
In-Reply-To: <480375.rc2696040269@nixpkgs.nixlore.dev>
References: <480375@nixpkgs.nixlore.dev> <480375.rc2696040269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480375#discussion_r2701235096
X-GitHub-Login: JeffDess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/common.nix b/pkgs/tools/networking/openconnect/common.nix
> @@ -55,13 +60,18 @@ stdenv.mkDerivation {
>      autoreconfHook
>    ];
>  
> +  passthru.updateScript = unstableGitUpdater {
> +    tagPrefix = "v";
> +  };

We'll stick with `unstableGitUpdater` then.
