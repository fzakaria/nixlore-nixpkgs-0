From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veloren: fixed to support darwin
Date: Tue, 19 May 2026 20:46:13 +0000
Message-ID: <521756.rc3269514832@nixpkgs.nixlore.dev>
In-Reply-To: <521756.rc3269461300@nixpkgs.nixlore.dev>
References: <521756@nixpkgs.nixlore.dev> <521756.rc3269461300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521756#discussion_r3269514832
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -122,9 +134,10 @@ rustPlatform.buildRustPackage {
>      homepage = "https://www.veloren.net";
>      license = lib.licenses.gpl3Only;
>      mainProgram = "veloren-voxygen";
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.all;

I guess my headcannon is that it's innocent until proven guilty, in which case it can go into brokenPlatforms?
