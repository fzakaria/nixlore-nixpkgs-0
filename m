From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vuetorrent: add yarn to maintainers
Date: Thu, 10 Dec 2026 09:46:34 +0000
Message-ID: <600247.rc4870339420@nixpkgs.nixlore.dev>
In-Reply-To: <600247.patch.5e91f264194c@nixpkgs.nixlore.dev>
References: <600247@nixpkgs.nixlore.dev> <600247.patch.5e91f264194c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600247#discussion_r4870339420
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vuetorrent/package.nix b/pkgs/by-name/vu/vuetorrent/package.nix
> @@ -35,6 +35,9 @@ buildNpmPackage rec {
>      changelog = "https://github.com/VueTorrent/VueTorrent/releases/tag/${src.tag}";
>      license = lib.licenses.gpl3Only;
>      platforms = lib.platforms.all;
> -    maintainers = with lib.maintainers; [ redxtech ];
> +    maintainers = with lib.maintainers; [
> +      redxtech
> +      yarn
> +    ];

Okay, okay. You’re already a maintainer. I had overlooked that. Even so, all you’re doing here is adding your name somewhere. Why?
