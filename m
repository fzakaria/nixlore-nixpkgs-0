From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winboat: 0.8.7 -> 0.9.0
Date: Sat, 29 Nov 2025 09:35:46 +0000
Message-ID: <465805.rc2572919453@nixpkgs.nixlore.dev>
In-Reply-To: <465805.rc2572916824@nixpkgs.nixlore.dev>
References: <465805@nixpkgs.nixlore.dev> <465805.rc2572916824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465805#discussion_r2572919453
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winboat/package.nix b/pkgs/by-name/wi/winboat/package.nix
> @@ -8,22 +8,29 @@
> [...]
>    buildNpmPackage,
>    fetchFromGitHub,
>    makeDesktopItem,
>    copyDesktopItems,
>    nix-update-script,
> +
> +  dockerSupport ? true,
> +  podmanSupport ? true,

Unsure what overlay you are talking about, could you clarify?
