From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nemorosa: init service
Date: Mon, 05 Jan 2026 10:59:32 +0000
Message-ID: <462968.rc2661106191@nixpkgs.nixlore.dev>
In-Reply-To: <462968.rc2659976893@nixpkgs.nixlore.dev>
References: <462968@nixpkgs.nixlore.dev> <462968.rc2659976893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462968#discussion_r2661106191
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/nemorosa.nix b/nixos/modules/services/torrent/nemorosa.nix
> @@ -0,0 +1,228 @@
> [...]
> +
> +    group = mkOption {
> +      type = str;
> +      default = "nemorosa";
> +      description = "Group to run nemorosa as.";
> +    };
> +
> +    configDir = mkOption {

That's nice, I wasn't aware of this. Cuts down the amount of code a whole lot. Done.
