From: "Mahdi-zarei" <Mahdi-zarei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] throne: 1.2.4 -> 1.3.1
Date: Fri, 25 Sep 2026 15:01:48 +0000
Message-ID: <566708.rc4105808808@nixpkgs.nixlore.dev>
In-Reply-To: <566708.rc4103645387@nixpkgs.nixlore.dev>
References: <566708@nixpkgs.nixlore.dev> <566708.rc4103645387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566708#discussion_r4105808808
X-GitHub-Login: Mahdi-zarei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/throne/package.nix b/pkgs/by-name/th/throne/package.nix
> @@ -163,10 +163,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      "with_openvpn"
> +      "with_openconnect"
>        "badlinkname"
> -      "tfogo_checklinkname"
> +      "tfogo_checklinkname0"
>        "with_naive_outbound"
>        "with_purego" # use prebuilt .so instead of prebuilt .a files for cronet-go
> +      "noparentcheck" # ThroneCore and the GUI live in different store paths

The GUI is not really a security wrapper here, they are co-verifying each other.
