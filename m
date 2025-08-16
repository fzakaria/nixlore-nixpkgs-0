From: "yueneiqi" <yueneiqi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectl: init at 4.3.20.1
Date: Sat, 16 Aug 2025 10:36:12 +0000
Message-ID: <433364.rc2280350618@nixpkgs.nixlore.dev>
In-Reply-To: <433364.rc2277992395@nixpkgs.nixlore.dev>
References: <433364@nixpkgs.nixlore.dev> <433364.rc2277992395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433364#discussion_r2280350618
X-GitHub-Login: yueneiqi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collectl/package.nix b/pkgs/by-name/co/collectl/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +      dmidecode = getExe' dmidecode "dmidecode";
> +
> +      # Dummy tools for unavailable packages
> +      rpm = "${coreutils}/bin/false"; # rpm not available in Nix, use dummy
> +      lctl = "${coreutils}/bin/false"; # lustre tool not commonly available
> +      PCounter = "${coreutils}/bin/false"; # Not in nixpkgs
> +      VStat = "${coreutils}/bin/false"; # Not in nixpkgs
> +      OfedInfo = "${coreutils}/bin/false"; # Not in nixpkgs

Choose to unpatch them, reason in detail: https://github.com/NixOS/nixpkgs/pull/433364#issuecomment-3193571993
