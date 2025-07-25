From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xapp-thumbnailers: init at 1.2.8
Date: Fri, 25 Jul 2025 08:23:10 +0000
Message-ID: <428135.rc2230488833@nixpkgs.nixlore.dev>
In-Reply-To: <428135.rc2229859602@nixpkgs.nixlore.dev>
References: <428135@nixpkgs.nixlore.dev> <428135.rc2229859602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428135#discussion_r2230488833
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xapp-thumbnailers/package.nix b/pkgs/by-name/xa/xapp-thumbnailers/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    "epub"
> +    "gimp"
> +    "jxl"
> +    "mp3"
> +    "ora"
> +    "raw"
> +    "vorbiscomment"
> +  ];

I originally added this to the top because I had `thumbnailers ? allThumbnailers`. I thought once dcraw is fixed we can simply go back to that. Would you be okay with keeping this?
