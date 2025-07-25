From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xapp-thumbnailers: init at 1.2.8
Date: Fri, 25 Jul 2025 00:43:42 +0000
Message-ID: <428135.rc2229859778@nixpkgs.nixlore.dev>
In-Reply-To: <428135.patch.b3ad4503a867@nixpkgs.nixlore.dev>
References: <428135@nixpkgs.nixlore.dev> <428135.patch.b3ad4503a867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428135#discussion_r2229859778
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xapp-thumbnailers/package.nix b/pkgs/by-name/xa/xapp-thumbnailers/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    meson
> +    ninja
> +  ];
> +
> +  buildInputs = [
> +    gdk-pixbuf
> +    xapp
> +  ];

```suggestion
  ];
  
  allThumbnailers = [
    "aiff"
    "appimage"
    "epub"
    "gimp"
    "jxl"
    "mp3"
    "ora"
    "raw"
    "vorbiscomment"
  ];
  
```
