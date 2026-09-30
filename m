From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numix-gtk-theme: reinit at unstable-2021-06-08
Date: Wed, 30 Sep 2026 12:26:08 +0000
Message-ID: <568424.rc4144530191@nixpkgs.nixlore.dev>
In-Reply-To: <568424.patch.05588fa2199b@nixpkgs.nixlore.dev>
References: <568424@nixpkgs.nixlore.dev> <568424.patch.05588fa2199b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568424#discussion_r4144530191
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numix-gtk-theme/package.nix b/pkgs/by-name/nu/numix-gtk-theme/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {
> +    description = "Modern flat theme with a combination of light and dark elements (GNOME, Unity, Xfce and Openbox)";
> +    homepage = "https://numixproject.github.io";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [ romildo ];

Since none of the maintainers had responded to https://github.com/NixOS/nixpkgs/pull/544598 or sent a re-init PR on their own, I think it's probably not safe to say they are actively maintaining this package. Please put yourself down as the package maintainer.
