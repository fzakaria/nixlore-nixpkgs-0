From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-desktop: 1.7.14 -> 1.7.15, mark as broken on darwin
Date: Fri, 31 Oct 2025 08:39:22 +0000
Message-ID: <456852.rc2480530663@nixpkgs.nixlore.dev>
In-Reply-To: <456852.rc2480409320@nixpkgs.nixlore.dev>
References: <456852@nixpkgs.nixlore.dev> <456852.rc2480409320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456852#discussion_r2480530663
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
> @@ -4,7 +4,7 @@
>    fetchFromGitHub,
>    fetchYarnDeps,
>    nodejs,
> -  electron_37,
> +  electron,

Makes sense, thank you!
I did search for electron_38 at first but it seems it also suffers from the current nixos_search issues and didn't display on unstable search. Done!
