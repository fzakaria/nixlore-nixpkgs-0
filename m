From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.27.3 -> 1.28.0
Date: Wed, 01 Jul 2026 02:48:32 +0000
Message-ID: <537159.rc3502959025@nixpkgs.nixlore.dev>
In-Reply-To: <537159.patch.97406dc5373b@nixpkgs.nixlore.dev>
References: <537159@nixpkgs.nixlore.dev> <537159.patch.97406dc5373b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537159#discussion_r3502959025
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
> @@ -4,7 +4,7 @@
>    buildNpmPackage,
>    fetchFromGitHub,
>    makeWrapper,
> -  electron_40,
> +  electron_42,

electron_40 is EOL yesterday: https://endoflife.date/electron
