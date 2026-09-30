From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mojave-gtk-theme: reinit at 2024-11-15
Date: Wed, 30 Sep 2026 12:25:57 +0000
Message-ID: <568456.rc4144528545@nixpkgs.nixlore.dev>
In-Reply-To: <568456.patch.3729990b4b3b@nixpkgs.nixlore.dev>
References: <568456@nixpkgs.nixlore.dev> <568456.patch.3729990b4b3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568456#discussion_r4144528545
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mojave-gtk-theme/package.nix b/pkgs/by-name/mo/mojave-gtk-theme/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +    passthru.updateScript = gitUpdater { };
> +
> +    meta = {
> +      description = "Mac OSX Mojave like theme for GTK based desktop environments";
> +      homepage = "https://github.com/vinceliuice/Mojave-gtk-theme";
> +      license = lib.licenses.gpl3Only;
> +      platforms = lib.platforms.unix;
> +      maintainers = [ lib.maintainers.romildo ];

Since none of the maintainers had responded to https://github.com/NixOS/nixpkgs/pull/544598 or sent a re-init PR on their own, I think it's probably not safe to say they are actively maintaining this package. Please put yourself down as the package maintainer.
