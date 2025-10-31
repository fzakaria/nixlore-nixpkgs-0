From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-desktop: 1.7.14 -> 1.7.15, mark as broken on darwin
Date: Fri, 31 Oct 2025 07:45:06 +0000
Message-ID: <456852.rc2480409320@nixpkgs.nixlore.dev>
In-Reply-To: <456852.patch.d77cb1dc4197@nixpkgs.nixlore.dev>
References: <456852@nixpkgs.nixlore.dev> <456852.patch.d77cb1dc4197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456852#discussion_r2480409320
X-GitHub-Login: yuyuyureka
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

please keep it pinned at electron_28
