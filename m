From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiosource: init at 1.4
Date: Sun, 11 Jan 2026 21:31:43 +0000
Message-ID: <473776.rc2680321604@nixpkgs.nixlore.dev>
In-Reply-To: <473776.patch.101cace000e1@nixpkgs.nixlore.dev>
References: <473776@nixpkgs.nixlore.dev> <473776.patch.101cace000e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473776#discussion_r2680321604
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiosource/package.nix b/pkgs/by-name/au/audiosource/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  android-tools,
> +  pulseaudio,
> +  coreutils,
> +}:
> +
> +let
> +  audiosource-apk = fetchurl {
> +    url = "https://github.com/gdzx/audiosource/releases/download/v1.4/audiosource.apk";

The version number in this URL should be set to `finalAttrs.version`, otherwise your APK's will not match version.
