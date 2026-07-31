From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fluent-gtk-theme: revert & remove GTK2
Date: Fri, 31 Jul 2026 16:18:17 +0000
Message-ID: <547751.rc3691811889@nixpkgs.nixlore.dev>
In-Reply-To: <547751.patch.f8d6e9226057@nixpkgs.nixlore.dev>
References: <547751@nixpkgs.nixlore.dev> <547751.patch.f8d6e9226057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547751#discussion_r3691811889
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluent-gtk-theme/package.nix b/pkgs/by-name/fl/fluent-gtk-theme/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +        --dest $out/share/themes
> +
> +      jdupes --quiet --link-soft --recurse $out/share
> +
> +      runHook postInstall
> +    '';
> +
> +    passthru.updateScript = gitUpdater { };

Why not use `nix-update-script`?
