From: "korken89" <korken89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kibot: init at 1.8.5
Date: Sun, 05 Apr 2026 07:30:49 +0000
Message-ID: <505852.rc3036535367@nixpkgs.nixlore.dev>
In-Reply-To: <505852@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852#discussion_r3036535367
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
> @@ -23,6 +23,28 @@
>        };
>      };
>    };
> +  "kicad9" = {
> +    kicadVersion = {
> +      version = "9.0.8";
> +      src = {
> +        rev = "1b361e77008b6a38253c4d90d7c749f4aef0f07f";

From kicad view: Have you tested if the update script won't break here? It works be unfortunate if the auto updates from the bot stops working. I'm out traveling and won't be able to test for a while.
