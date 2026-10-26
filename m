From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typesetter: 0.16.1 -> 0.16.5
Date: Mon, 26 Oct 2026 12:07:30 +0000
Message-ID: <577396.rc4377016634@nixpkgs.nixlore.dev>
In-Reply-To: <577396.rc4376983469@nixpkgs.nixlore.dev>
References: <577396@nixpkgs.nixlore.dev> <577396.rc4376983469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577396#discussion_r4377016634
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typesetter/package.nix b/pkgs/by-name/ty/typesetter/package.nix
> @@ -60,6 +71,11 @@ stdenv.mkDerivation (finalAttrs: {
>      rustc
>      shared-mime-info # update-mime-database
>      wrapGAppsHook4
> +  ]
> +  # Upstream does not install a desktop file on darwin, so the post-install

Sure, I reworded this one.
