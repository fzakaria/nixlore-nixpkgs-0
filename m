From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docker_29: init at 29.1.2
Date: Sat, 06 Dec 2025 15:12:12 +0000
Message-ID: <468198.rc2594994696@nixpkgs.nixlore.dev>
In-Reply-To: <468198.patch.bf8f683cdc55@nixpkgs.nixlore.dev>
References: <468198@nixpkgs.nixlore.dev> <468198.patch.bf8f683cdc55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468198#discussion_r2594994696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -18,6 +18,8 @@ let
>        composeSupport ? true,
>        sbomSupport ? false,
>        initSupport ? false,
> +      # Enables build changes specific to v29+ (nftables, runc shim v2)

This should depend on the version number with versionAtLeast
