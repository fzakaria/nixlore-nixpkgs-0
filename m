From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucide: init at 0.541.0
Date: Tue, 26 Aug 2025 10:22:53 +0000
Message-ID: <436766.rc2300532381@nixpkgs.nixlore.dev>
In-Reply-To: <436766.patch.799301ce9639@nixpkgs.nixlore.dev>
References: <436766@nixpkgs.nixlore.dev> <436766.patch.799301ce9639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436766#discussion_r2300532381
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lucide/package.nix b/pkgs/by-name/lu/lucide/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      mkdir -p $out/share/fonts/truetype
> +      cp -a *.ttf $out/share/fonts/truetype/
> +    '';
> +
> +    meta = {
> +      homepage = "https://lucide.dev/";
> +      description = "Open-source icon library that provides 1000+ icons";
> +      downloadPage = url;

You can use `finalAttrs.src.url` instead of `let..in`.
