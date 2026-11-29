From: "lethargii" <lethargii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomm: init at 0.15.2
Date: Sun, 29 Nov 2026 09:36:43 +0000
Message-ID: <581037.c7253878679@nixpkgs.nixlore.dev>
In-Reply-To: <581037@nixpkgs.nixlore.dev>
References: <581037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581037#issuecomment-7253878679
X-GitHub-Login: lethargii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd suggest adding in this fix for `webp` images: https://github.com/RoGreat/nur-packages/blob/dc57b6f9b3fb2ff7e1f6f07d424d93900901ac58/pkgs/stable/nomm/package.nix#L83-L92
> 
>   postInstall = ''
>   ...
>       export GDK_PIXBUF_MODULE_FILE="${
>         gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
>           extraLoaders = [
>             webp-pixbuf-loader
>           ];
>         }
>       }
>   '';
> 
> May or may not still be an issue.

I added the fix.
