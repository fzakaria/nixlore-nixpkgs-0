From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots_0_18: drop
Date: Wed, 13 May 2026 09:02:41 +0000
Message-ID: <519698.rc3232865491@nixpkgs.nixlore.dev>
In-Reply-To: <519698.rc3232853615@nixpkgs.nixlore.dev>
References: <519698@nixpkgs.nixlore.dev> <519698.rc3232853615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519698#discussion_r3232865491
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
> @@ -159,7 +159,7 @@ stdenv.mkDerivation (finalAttrs: {
>      vulkan-headers
>    ]
>    ++ lib.optionals enableExecutable (
> -    wlroots_0_18.buildInputs
> +    wlroots_0_19.buildInputs

It is arguably more accurate  to use wlroots_0_19, as that's what gamescope's branch of wlroots (roughly) tracks.
