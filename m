From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm-luks: drop
Date: Mon, 27 Jul 2026 15:18:22 +0000
Message-ID: <545813.rc3658498161@nixpkgs.nixlore.dev>
In-Reply-To: <545813.patch.2b71fd4d3175@nixpkgs.nixlore.dev>
References: <545813@nixpkgs.nixlore.dev> <545813.patch.2b71fd4d3175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545813#discussion_r3658498161
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2312,6 +2301,7 @@ mapAliases {
>    tor-browser-bundle-bin = throw "'tor-browser-bundle-bin' has been renamed to/replaced by 'tor-browser'"; # Converted to throw 2025-10-27
>    tora = throw "'tora' has been removed due to outdated KF5 dependencies."; # Added 2026-05-01
>    torrent7z = throw "torrent7z is unmaintained and used a p7zip version from 2009. Consider using p7zip with the arguments to remove entropy instead"; # added 2026-05-09
> +  tpm-luks = throw "'tpm-luks' has been removed due to a lack of maintenence"; # Added 2026-07-27

Sorry, just noticed a typo just now
```suggestion
  tpm-luks = throw "'tpm-luks' has been removed due to a lack of maintenance"; # Added 2026-07-27
```
