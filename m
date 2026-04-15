From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {,fcitx5-}openbangla-keyboard: migrate to by-name, preserve overrides
Date: Wed, 15 Apr 2026 03:09:09 +0000
Message-ID: <508973.rc3083723623@nixpkgs.nixlore.dev>
In-Reply-To: <508973.patch.6c2d1cec330b@nixpkgs.nixlore.dev>
References: <508973@nixpkgs.nixlore.dev> <508973.patch.6c2d1cec330b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508973#discussion_r3083723623
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-openbangla-keyboard/package.nix b/pkgs/by-name/fc/fcitx5-openbangla-keyboard/package.nix
> @@ -0,0 +1,10 @@
> [...]
> +  openbangla-keyboard,
> +  withFcitx5Support ? true,
> +}:
> +
> +openbangla-keyboard.override {
> +  inherit
> +    withFcitx5Support
> +    ;

withIbusSupport = false;

This would preserve the existing behaviour.
