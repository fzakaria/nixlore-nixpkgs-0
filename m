From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Fri, 21 Aug 2026 14:06:28 +0000
Message-ID: <550073.rc3830871062@nixpkgs.nixlore.dev>
In-Reply-To: <550073.patch.14c4662dcd6f@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev> <550073.patch.14c4662dcd6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#discussion_r3830871062
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bonfire/generic.nix b/pkgs/by-name/bo/bonfire/generic.nix
> @@ -0,0 +1,963 @@
> [...]
> +                  cp --no-preserve=mode --remove-destination --force "$(realpath config/config.exs)" config/config.exs
> +                ''
> +
> +                # Explanation: set skip_compilation? to let nix provide Rust libraries,
> +                # and load_from because rustler defaults to priv/native/#{crate}
> +                # but deps_nix installs into priv/native/lib#{crate}.
> +                #
> +                # Issue: https://github.com/code-supply/deps_nix/issues/36

This issue is resolved, so the code should be updated here.
