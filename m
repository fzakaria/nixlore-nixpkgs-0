From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kwi: init at 0.1.0-unstable-2026-10-30
Date: Sat, 07 Nov 2026 22:07:59 +0000
Message-ID: <581011.rc4503923137@nixpkgs.nixlore.dev>
In-Reply-To: <581011.patch.ef7442da7c46@nixpkgs.nixlore.dev>
References: <581011@nixpkgs.nixlore.dev> <581011.patch.ef7442da7c46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581011#discussion_r4503923137
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/kwi/default.nix b/pkgs/kde/misc/kwi/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  kpty,
> +  kwidgetsaddons,
> +  kwindowsystem,
> +  kxmlgui,
> +  qqc2-desktop-style,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

mkKdeDerivation should be used instead, I think
