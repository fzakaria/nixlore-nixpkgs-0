From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: 1.2.3 -> 1.2.4
Date: Fri, 24 Apr 2026 12:39:40 +0000
Message-ID: <513068.rc3137727155@nixpkgs.nixlore.dev>
In-Reply-To: <513068.rc3137692709@nixpkgs.nixlore.dev>
References: <513068@nixpkgs.nixlore.dev> <513068.rc3137692709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513068#discussion_r3137727155
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-du/package.nix b/pkgs/by-name/ni/nix-du/package.nix
> @@ -3,36 +3,34 @@
>    fetchFromGitHub,
>    rustPlatform,
>    nixVersions,
> -  nlohmann_json,
> -  boost,
> +  nixImplem ? nixVersions.nix_2_34,

in the last year or so I have not been proactive enough to fix build with recent nix versions so I would like to keep the pinning. I don't think I can keep it in all-packages.nix as a callPackage argument now that it's in by-name
