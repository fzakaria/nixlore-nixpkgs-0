From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreqos: init at 2.2
Date: Tue, 11 Aug 2026 16:37:51 +0000
Message-ID: <549846.rc3759872160@nixpkgs.nixlore.dev>
In-Reply-To: <549846.patch.6ca8e3c272ec@nixpkgs.nixlore.dev>
References: <549846@nixpkgs.nixlore.dev> <549846.patch.6ca8e3c272ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549846#discussion_r3759872160
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/libreqos.nix b/nixos/modules/services/networking/libreqos.nix
> @@ -0,0 +1,181 @@
> [...]
> +  };
> +
> +  options.services.libreqos = {
> +    enable = lib.mkEnableOption "LibreQoS, a traffic shaping and quality-of-experience management platform";
> +
> +    package = lib.mkPackageOption pkgs "libreqos" { };
> +
> +    openFirewall = lib.mkOption {

mkEnableOption?
