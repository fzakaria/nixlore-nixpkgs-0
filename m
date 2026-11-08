From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: 0-unstable-2025-06-25 -> 2025-09-27
Date: Sun, 08 Nov 2026 16:19:59 +0000
Message-ID: <584981.rc4506895586@nixpkgs.nixlore.dev>
In-Reply-To: <584981.patch.739d35f7ca24@nixpkgs.nixlore.dev>
References: <584981@nixpkgs.nixlore.dev> <584981.patch.739d35f7ca24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584981#discussion_r4506895586
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ft/fteqw/package.nix b/pkgs/by-name/ft/fteqw/package.nix
> @@ -0,0 +1,223 @@
> [...]
> +      It includes various features such as extended map
> +      limits, vulkan and OpenGL renderers, a dedicated
> +      server, and fteqcc, for easier QuakeC development
> +    '';
> +    maintainers = with maintainers; [ necrophcodr ];
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "Hybrid and versatile game engine";
    homepage = "https://fteqw.org";
    longDescription = ''
      FTE is a game engine baed on QuakeWorld able to
      play games such as Quake 1, 2, 3, and Hexen 2.
      It includes various features such as extended map
      limits, vulkan and OpenGL renderers, a dedicated
      server, and fteqcc, for easier QuakeC development
    '';
    maintainers = with lib.maintainers; [ necrophcodr ];
    license = lib.licenses.gpl2Plus;
    platforms = lib.platforms.linux;
  };
```
