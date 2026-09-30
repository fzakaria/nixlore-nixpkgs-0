From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flat-remix-gtk: reinit at 20240730
Date: Wed, 30 Sep 2026 12:11:20 +0000
Message-ID: <568460.rc4144414741@nixpkgs.nixlore.dev>
In-Reply-To: <568460.patch.9a25932a5cab@nixpkgs.nixlore.dev>
References: <568460@nixpkgs.nixlore.dev> <568460.patch.9a25932a5cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568460#discussion_r4144414741
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flat-remix-gtk/package.nix b/pkgs/by-name/fl/flat-remix-gtk/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "GTK application theme inspired by material design";
> +    homepage = "https://drasite.com/flat-remix-gtk";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.all;
> +    maintainers = [ lib.maintainers.mkg20001 ];

Since none of the maintainers had responded to https://github.com/NixOS/nixpkgs/pull/544598 or sent a re-init PR on their own, I think it's probably not safe to say they are actively maintaining this package. Please put yourself down as the package maintainer.
