From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-ori: init at 0.1
Date: Fri, 16 Oct 2026 04:17:30 +0000
Message-ID: <569644.rc4290876181@nixpkgs.nixlore.dev>
In-Reply-To: <569644.patch.3018633ed665@nixpkgs.nixlore.dev>
References: <569644@nixpkgs.nixlore.dev> <569644.patch.3018633ed665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569644#discussion_r4290876181
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-ori/package.nix b/pkgs/by-name/fc/fcitx5-ori/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  meta = {
> +    description = "A simple theme with round corners for fcitx5.";
> +    homepage = "https://github.com/Reverier-Xu/Ori-fcitx5";
> +    license = lib.licenses.mpl20;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [ cubewhy ];
> +  };

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

```suggestion
  meta = {
    description = "Theme with round corners for fcitx5";
    homepage = "https://github.com/Reverier-Xu/Ori-fcitx5";
    license = lib.licenses.mpl20;
    maintainers = with lib.maintainers; [ cubewhy ];
  };
```
