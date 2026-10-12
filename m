From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geeqie: 2.9 -> 3.3
Date: Mon, 12 Oct 2026 05:51:14 +0000
Message-ID: <572606.rc4245018726@nixpkgs.nixlore.dev>
In-Reply-To: <572606.patch.91f99c55e54c@nixpkgs.nixlore.dev>
References: <572606@nixpkgs.nixlore.dev> <572606.patch.91f99c55e54c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572606#discussion_r4245018726
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geeqie/package.nix b/pkgs/by-name/ge/geeqie/package.nix
> @@ -149,6 +147,16 @@ stdenv.mkDerivation (finalAttrs: {
>              lcms2
>            ]
>          }:$PATH'
> +        # Sets file mtime to the Exif.Image.DateTime of the file.
> +        # Requires exiv2, and exiftool.

```suggestion
```

I would either delete the line or adapt it to add `zenity`
