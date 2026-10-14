From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] somewm, nixos/somewm: init
Date: Wed, 14 Oct 2026 14:41:04 +0000
Message-ID: <573086.rc4272252311@nixpkgs.nixlore.dev>
In-Reply-To: <573086.rc4272110340@nixpkgs.nixlore.dev>
References: <573086@nixpkgs.nixlore.dev> <573086.rc4272110340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573086#discussion_r4272252311
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/somewm/package.nix b/pkgs/by-name/so/somewm/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +  passthru = {
> +    providedSessions = [ "somewm" ];
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "AwesomeWM ported to Wayland";

done
