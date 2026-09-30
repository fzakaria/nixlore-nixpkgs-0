From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanagawa-gtk-theme: reinit at 0-unstable-2023-07-03
Date: Wed, 30 Sep 2026 12:19:55 +0000
Message-ID: <568459.rc4144478130@nixpkgs.nixlore.dev>
In-Reply-To: <568459.patch.efc6558f66d0@nixpkgs.nixlore.dev>
References: <568459@nixpkgs.nixlore.dev> <568459.patch.efc6558f66d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568459#discussion_r4144478130
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanagawa-gtk-theme/package.nix b/pkgs/by-name/ka/kanagawa-gtk-theme/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "GTK theme with the Kanagawa colour palette";
> +    homepage = "https://github.com/Fausto-Korpsvart/Kanagawa-GKT-Theme";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ iynaix ];

Since none of the maintainers had responded to https://github.com/NixOS/nixpkgs/pull/544598 or sent a re-init PR on their own, I think it's probably not safe to say they are actively maintaining this package. Please put yourself down as the package maintainer.
