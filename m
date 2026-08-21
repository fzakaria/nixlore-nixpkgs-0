From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Fri, 21 Aug 2026 14:11:43 +0000
Message-ID: <550073.rc3830913393@nixpkgs.nixlore.dev>
In-Reply-To: <550073.patch.14c4662dcd6f@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev> <550073.patch.14c4662dcd6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#discussion_r3830913393
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bonfire/generic.nix b/pkgs/by-name/bo/bonfire/generic.nix
> @@ -0,0 +1,963 @@
> [...]
> +          ln -s extensions/bonfire_ui_common/assets \
> +                assets
> +        ''
> +
> +        # FixMe(functional/completeness): workaround
> +        # some settings have a different value during runtime compared to compile time,
> +        # at least :rustler_precompiled and :mime
> +        # Issue: https://github.com/bonfire-networks/bonfire-app/issues/1696

Is this still an issue to FixMe? The upstream issue was closed as possibly resolved.
