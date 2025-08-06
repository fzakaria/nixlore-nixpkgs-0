From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Wed, 06 Aug 2025 04:44:56 +0000
Message-ID: <431307.rc2255850037@nixpkgs.nixlore.dev>
In-Reply-To: <431307.patch.73da1baabeef@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev> <431307.patch.73da1baabeef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#discussion_r2255850037
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-color-widgets/default.nix b/pkgs/development/libraries/qt-color-widgets/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://gitlab.com/mattbas/Qt-Color-Widgets";
> +    description = "Qt (C++) widgets to manage color inputs";
> +    license = licenses.lgpl3Plus;
> +    maintainers = with maintainers; [ dmkhitaryan ];
> +    platforms = [ "x86_64-linux" ];
> +  };

```suggestion
  meta = {
    homepage = "https://gitlab.com/mattbas/Qt-Color-Widgets";
    description = "Qt (C++) widgets to manage color inputs";
    license = lib.licenses.lgpl3Plus;
    maintainers = with lib.maintainers; [ dmkhitaryan ];
    platforms = [ "x86_64-linux" ];
  };
```
does it not support other platforms?
