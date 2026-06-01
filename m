From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] polymath: init at 1.4.0.7
Date: Mon, 01 Jun 2026 16:12:15 +0000
Message-ID: <495100.rc3335559387@nixpkgs.nixlore.dev>
In-Reply-To: <495100.patch.61974a2ecaee@nixpkgs.nixlore.dev>
References: <495100@nixpkgs.nixlore.dev> <495100.patch.61974a2ecaee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495100#discussion_r3335559387
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymath/package.nix b/pkgs/by-name/po/polymath/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  xprop,
> +  libayatana-appindicator,
> +  libusb1,
> +  mpv,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "polymath";
> +  version = "1.4.0.7";

```suggestion
  version = "1.4.1.11";
  hash = "sha256-el6oryrRYx/0wl0XGGuExDeRceS2gQSZhZOXT5BEwFg=";
```

New version released.
