From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opera: init at 121.0.5600.50
Date: Wed, 03 Sep 2025 09:39:58 +0000
Message-ID: <439788.rc2318399442@nixpkgs.nixlore.dev>
In-Reply-To: <439788.patch.513c4f61b0db@nixpkgs.nixlore.dev>
References: <439788@nixpkgs.nixlore.dev> <439788.patch.513c4f61b0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439788#discussion_r2318399442
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opera/package.nix b/pkgs/by-name/op/opera/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +  wrapGAppsHook3,
> +  qt6,
> +  proprietaryCodecs ? false,
> +  vivaldi-ffmpeg-codecs,
> +}:
> +
> +let
> +  mirror = "https://get.geo.opera.com/pub/opera/desktop";

it's used in code only once, so no need to abstract it
