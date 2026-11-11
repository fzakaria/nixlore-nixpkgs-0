From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aprs-symbols: init at 2024-unstable
Date: Wed, 11 Nov 2026 23:04:22 +0000
Message-ID: <526385.rc4544190203@nixpkgs.nixlore.dev>
In-Reply-To: <526385.patch.33fc0d9c2a0c@nixpkgs.nixlore.dev>
References: <526385@nixpkgs.nixlore.dev> <526385.patch.33fc0d9c2a0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526385#discussion_r4544190203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aprs-symbols/package.nix b/pkgs/by-name/ap/aprs-symbols/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = {
> +    description = "The aprs.fi high-resolution symbol set";
> +    longDescription = ''
> +      This is a new APRS symbol graphics set, which can be used by any APRS applications.
> +      It targets modern high-resolution displays, including Retina and 4K displays.
> +    '';
> +    homepage = "https://github.com/hessu/aprs-symbols";
> +    license = lib.licenses.free;

The license situation is a lot more complex than this https://github.com/hessu/aprs-symbols/blob/master/COPYRIGHT.md
