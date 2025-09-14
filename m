From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] font-bitstream-{100dpi,75dpi,type1}: refactor, move to pkgs/by-name and rename from xorg.fontbitstream*, xorg.fontbitstreamspeedo: drop
Date: Sun, 14 Sep 2025 09:50:43 +0000
Message-ID: <442323.rc2347226891@nixpkgs.nixlore.dev>
In-Reply-To: <442323.patch.4c4fd26ced79@nixpkgs.nixlore.dev>
References: <442323@nixpkgs.nixlore.dev> <442323.patch.4c4fd26ced79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442323#discussion_r2347226891
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -187,6 +187,7 @@ self: with self; {
>    fontbhtype1 = font-bh-type1;
>    fontbitstream100dpi = font-bitstream-100dpi;
>    fontbitstream75dpi = font-bitstream-75dpi;
> +  fontbitstreamspeedo = throw "Bitstream Speedo is an obsolete font format that hasn't been supported by Xorg since 2005";

Any throw needs to be behind `config.allowAliases`.
