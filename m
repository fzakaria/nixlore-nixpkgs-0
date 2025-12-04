From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [Backport release-25.11] pretalx: 2025.2.0 -> 2025.2.1
Date: Thu, 04 Dec 2025 13:35:21 +0000
Message-ID: <467674.rc2589114280@nixpkgs.nixlore.dev>
In-Reply-To: <467674.patch.5e32864bcf2b@nixpkgs.nixlore.dev>
References: <467674@nixpkgs.nixlore.dev> <467674.patch.5e32864bcf2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467674#discussion_r2589114280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
> @@ -57,8 +57,8 @@ let
>      platforms = lib.platforms.linux;
>    };
>  
> -  frontend = buildNpmPackage {
> -    pname = "pretalx-frontend";
> +  pretix-schedule-editor = buildNpmPackage {
> +    pname = "pretalx-schedule-editorc";

https://github.com/NixOS/nixpkgs/pull/467830
