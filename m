From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Fri, 25 Jul 2025 17:44:24 +0000
Message-ID: <427615.rc2231696150@nixpkgs.nixlore.dev>
In-Reply-To: <427615.rc2230016235@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.rc2230016235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2231696150
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dict/gcide/default.nix b/pkgs/servers/dict/gcide/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +    echo "en_US.UTF-8" > "$out/share/dictd/locale";
> +
> +    install -m 0755 -d "$out/share/doc/dict-gcide";
> +    install -m 0644 -t "$out/share/doc/dict-gcide/" "${gcide.out}"/{README,INFO,pronunc.txt};
> +  '';
> +
> +  meta = {
> +    description = "GNU version of the Collaborative International Dictionary of English for dictd et al";

Kleptoed the `meta.description`, and just about everything else, from the [AUR `dict-gcide`](https://aur.archlinux.org/packages/dict-gcide) `PKGBUILD` script I did x-)

I'll be sure to update though to what GNU has instead!
