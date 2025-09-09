From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xapp-thumbnailers: init at 1.2.8
Date: Tue, 09 Sep 2025 17:31:12 +0000
Message-ID: <428135.rc2334312258@nixpkgs.nixlore.dev>
In-Reply-To: <428135.patch.b3ad4503a867@nixpkgs.nixlore.dev>
References: <428135@nixpkgs.nixlore.dev> <428135.patch.b3ad4503a867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428135#discussion_r2334312258
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xapp-thumbnailers/package.nix b/pkgs/by-name/xa/xapp-thumbnailers/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    "ora"
> +    "vorbiscomment"
> +  ],
> +
> +  # passthru.updateScript
> +  nix-update-script,
> +}:
> +

```suggestion
let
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
in
```
