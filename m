From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueman: enable polkit by default
Date: Mon, 07 Dec 2026 23:17:20 +0000
Message-ID: <598522.rc4833486248@nixpkgs.nixlore.dev>
In-Reply-To: <598522.rc4832960918@nixpkgs.nixlore.dev>
References: <598522@nixpkgs.nixlore.dev> <598522.rc4832960918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598522#discussion_r4833486248
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blueman/package.nix b/pkgs/by-name/bl/blueman/package.nix
> @@ -17,7 +17,9 @@
>    wrapGAppsHook3,
>    gobject-introspection,
>    networkmanager,
> +  polkit,
>    withPulseAudio ? stdenv.hostPlatform.isLinux,
> +  withPolkit ? true,
>    libpulseaudio,
>    procps,

Thank you for the review, addressed!
