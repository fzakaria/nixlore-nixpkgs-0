From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rux: init at 0.3.0
Date: Sun, 05 Jul 2026 17:52:39 +0000
Message-ID: <538690.rc3525351253@nixpkgs.nixlore.dev>
In-Reply-To: <538690.rc3525304488@nixpkgs.nixlore.dev>
References: <538690@nixpkgs.nixlore.dev> <538690.rc3525304488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538690#discussion_r3525351253
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2843,6 +2841,8 @@ with pkgs;
>  
>    quota = if stdenv.hostPlatform.isLinux then linuxquota else unixtools.quota;
>  
> +  rux = callPackage ../development/compilers/rux { };

You still need to do this ^
