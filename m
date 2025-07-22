From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feat(kde): introduce Plasma6 styling plugin `Klassy`
Date: Tue, 22 Jul 2025 07:06:26 +0000
Message-ID: <426928.rc2221440363@nixpkgs.nixlore.dev>
In-Reply-To: <426928.rc2221392851@nixpkgs.nixlore.dev>
References: <426928@nixpkgs.nixlore.dev> <426928.rc2221392851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426928#discussion_r2221440363
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klassy/package.nix b/pkgs/by-name/kl/klassy/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    kdePackages.qtsvg
> +  ];
> +
> +  meta = {
> +    description = "A highly customizable binary Window Decoration and Application Style plugin for recent versions of the KDE Plasma desktop";
> +    homepage = "https://github.com/paulmcauley/klassy";
> +    license = [
> +      lib.licenses.gpl2Only

https://github.com/paulmcauley/klassy/tree/plasma6.3/LICENSES

And files have different info about licenses
