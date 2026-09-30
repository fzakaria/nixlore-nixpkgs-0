From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stilo-themes: reinit at 4.0
Date: Wed, 30 Sep 2026 12:09:48 +0000
Message-ID: <568462.rc4144402774@nixpkgs.nixlore.dev>
In-Reply-To: <568462.patch.2e815759e511@nixpkgs.nixlore.dev>
References: <568462@nixpkgs.nixlore.dev> <568462.patch.2e815759e511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568462#discussion_r4144402774
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stilo-themes/package.nix b/pkgs/by-name/st/stilo-themes/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Minimalistic GTK, gnome shell and Xfce themes";
> +    homepage = "https://github.com/lassekongo83/stilo-themes";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.linux;
> +    maintainers = [ lib.maintainers.romildo ];

Since none of the maintainers had responded to https://github.com/NixOS/nixpkgs/pull/544598 or sent a re-init PR on their own, I think it's probably not safe to say they are actively maintaining this package. Please put yourself down as the package maintainer.
