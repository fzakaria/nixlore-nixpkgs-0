From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: add configurability, fix missing pulseaudio
Date: Thu, 27 Nov 2025 13:47:40 +0000
Message-ID: <456781.rc2568774691@nixpkgs.nixlore.dev>
In-Reply-To: <456781.patch.e5e04be45a5b@nixpkgs.nixlore.dev>
References: <456781@nixpkgs.nixlore.dev> <456781.patch.e5e04be45a5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456781#discussion_r2568774691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
> @@ -34,33 +27,88 @@
> [...]
> -  libjpeg_turbo,
> -  libkrb5,
> -  libopus,
> -  buildServer ? true,
> -  nocaps ? false,
> -  withUnfree ? false,
> +
> +  withWebview ? false,

All those options are insane. We are never going to validate those on updates and in combination, so something will likely be always broken.
