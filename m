From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: init at 4.2.0 (package only)
Date: Mon, 01 Sep 2025 22:51:43 +0000
Message-ID: <439308.rc2314630008@nixpkgs.nixlore.dev>
In-Reply-To: <439308.rc2314575750@nixpkgs.nixlore.dev>
References: <439308@nixpkgs.nixlore.dev> <439308.rc2314575750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439308#discussion_r2314630008
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +      NordVPN application for Linux.
> +      This package currently does not support meshnet.
> +      Additionally, if you enable firewall via `networking.firewall.enable = true;`,
> +      then you should also set `networking.firewall.checkReversePath = "loose";`.
> +      Contributions welcome!
> +    '';
> +    homepage = "https://github.com/nordsecurity/nordvpn-linux";
> +    license = lib.licenses.gpl3;

only: https://github.com/NordSecurity/nordvpn-linux?tab=GPL-3.0-1-ov-file
