From: "macuguita" <macuguita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandora-launcher: create macOS .app bundle
Date: Mon, 31 Aug 2026 15:06:49 +0000
Message-ID: <557789.rc3895683603@nixpkgs.nixlore.dev>
In-Reply-To: <557789.rc3887835732@nixpkgs.nixlore.dev>
References: <557789@nixpkgs.nixlore.dev> <557789.rc3887835732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557789#discussion_r3895683603
X-GitHub-Login: macuguita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
> @@ -82,22 +83,46 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    CFBundleInfoDictionaryVersion = "6.0";
> +    CFBundleName = "Pandora Launcher";
> +    CFBundlePackageType = "APPL";
> +    CFBundleShortVersionString = finalAttrs.version;
> +    CFBundleVersion = finalAttrs.version;
> +    NSHighResolutionCapable = true;
> +    NSMicrophoneUsageDescription = "A Minecraft mod wants to access your microphone.";
> +  };

> Do you want me to make a pr for the hook or @macuguita your happy to make a pr?

Yes you can do the hook! I've never done one before so i don't really have experience on this
