From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcpomatic: init at 2.19.1
Date: Sun, 30 Aug 2026 01:34:31 +0000
Message-ID: <554828.rc3888175535@nixpkgs.nixlore.dev>
In-Reply-To: <554828.patch.678438680f2b@nixpkgs.nixlore.dev>
References: <554828@nixpkgs.nixlore.dev> <554828.patch.678438680f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554828#discussion_r3888175535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dcpomatic/package.nix b/pkgs/by-name/dc/dcpomatic/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    description = "Convert video, audio and subtitles into DCP";
> +    homepage = "https://dcpomatic.com/";
> +    license = lib.licenses.gpl2;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [ logn ];
> +
> +    # will implement on darwin later
> +    broken = stdenv.hostPlatform.isDarwin;

```suggestion
    platforms = lib.platforms.isLinux;
    maintainers = with lib.maintainers; [ logn ];
```
broken is for things that worked before and can easily be fixed.
