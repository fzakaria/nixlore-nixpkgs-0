From: "yaaaarn" <yaaaarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vuetorrent: add yarn to maintainers
Date: Thu, 10 Dec 2026 13:04:56 +0000
Message-ID: <600247.rc4872734185@nixpkgs.nixlore.dev>
In-Reply-To: <600247.rc4870339420@nixpkgs.nixlore.dev>
References: <600247@nixpkgs.nixlore.dev> <600247.rc4870339420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600247#discussion_r4872734185
X-GitHub-Login: yaaaarn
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

So I can merge #570843. I'm an active user of vuetorrent and I keep up with its updates. I also didn't want to duplicate the PR that the auto updater made as it would have a higher chance of getting merged anyways.
