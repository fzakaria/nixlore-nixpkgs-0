From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/documentation.man: use {.note} macro for man-db note
Date: Wed, 25 Feb 2026 19:29:19 +0000
Message-ID: <494105.rc2854971656@nixpkgs.nixlore.dev>
In-Reply-To: <494105.patch.d3e5636b621f@nixpkgs.nixlore.dev>
References: <494105@nixpkgs.nixlore.dev> <494105.patch.d3e5636b621f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494105#discussion_r2854971656
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -282,8 +282,11 @@ in
> [...]
>          description = ''
>            Whether to generate the manual page index caches at runtime using
> -          a systemd service. Note that this is currently only supported by the
> -          man-db module.
> +          a systemd service.
> +
> +          ::: {.note}
> +          that this is currently only supported by the man-db module.

```suggestion
          This is currently only supported by the man-db module.
```

IMHO that fits better to the blue note box.
