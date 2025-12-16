From: "joostn" <joostn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluida-lv2: new package (FluidSynth as an LV2 plugin)
Date: Tue, 16 Dec 2025 12:25:48 +0000
Message-ID: <457790.rc2623078258@nixpkgs.nixlore.dev>
In-Reply-To: <457790.rc2620829720@nixpkgs.nixlore.dev>
References: <457790@nixpkgs.nixlore.dev> <457790.rc2620829720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457790#discussion_r2623078258
X-GitHub-Login: joostn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluida-lv2/package.nix b/pkgs/by-name/fl/fluida-lv2/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  meta = {
> +    description = "Fluidsynth as LV2 plugin";
> +    homepage = "https://github.com/brummer10/Fluida.lv2";
> +    license = lib.licenses.gpl2;
> +    maintainers = with lib.maintainers; [
> +      joostn
> +    ];
> +    platforms = [ "x86_64-linux" ];

There's no binary, it's an .so plugin
