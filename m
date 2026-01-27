From: "Renna42" <Renna42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscreen: init at 1.1.0
Date: Tue, 27 Jan 2026 16:24:37 +0000
Message-ID: <483633.rc2732831368@nixpkgs.nixlore.dev>
In-Reply-To: <483633.rc2732642198@nixpkgs.nixlore.dev>
References: <483633@nixpkgs.nixlore.dev> <483633.rc2732642198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483633#discussion_r2732831368
X-GitHub-Login: Renna42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  makeDesktopItem,
> +  electron_39,
> +  nodejs_22,
> +  nix-update-script,
> +}:
> +let
> +  electron = electron_39;
> +in

Maybe no need to make it very easy to override but I can do it.
