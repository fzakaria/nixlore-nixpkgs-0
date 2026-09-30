From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plano-theme: reinit at 4.0
Date: Wed, 30 Sep 2026 11:59:30 +0000
Message-ID: <568465.rc4144321638@nixpkgs.nixlore.dev>
In-Reply-To: <568465.patch.f1f1a4da6676@nixpkgs.nixlore.dev>
References: <568465@nixpkgs.nixlore.dev> <568465.patch.f1f1a4da6676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568465#discussion_r4144321638
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plano-theme/package.nix b/pkgs/by-name/pl/plano-theme/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Flat theme for GNOME and Xfce";
> +    homepage = "https://github.com/lassekongo83/plano-theme";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.unix;
> +    maintainers = [ lib.maintainers.romildo ];

Since none of the maintainers had responded to https://github.com/NixOS/nixpkgs/pull/544598 or sent a re-init PR on their own, I think it's probably not safe to say they are actively maintaining this package. Please put yourself down as the package maintainer.
