From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meandmyshadow: init at 0-unstable-2024-12-12
Date: Tue, 09 Jun 2026 16:14:53 +0000
Message-ID: <525227.rc3382173391@nixpkgs.nixlore.dev>
In-Reply-To: <525227.rc3319003173@nixpkgs.nixlore.dev>
References: <525227@nixpkgs.nixlore.dev> <525227.rc3319003173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525227#discussion_r3382173391
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meandmyshadow/package.nix b/pkgs/by-name/me/meandmyshadow/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      --replace-fail 'typedef struct _Mix_Music Mix_Music;' \
> +                    'typedef struct Mix_Music Mix_Music;'
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/meandmyshadow \
> +      --set SDL_VIDEODRIVER x11
> +  '';

What desktop are you using? Cuz i've been able to run the game with `SDL_VIDEODRIVER=wayland` on both
- Sway https://github.com/user-attachments/assets/a16d508b-f200-4169-940b-5cf83fb819a6
- Niri https://github.com/user-attachments/assets/048dc76f-19e4-4199-8603-71af2bcdf949
- and Hyprland https://github.com/user-attachments/assets/669a2fa3-5e49-4084-8bd0-531a3bb266d2

with zero changes to each WM's config

(also once again, press "Resolve conversation" on every other thread in this PR, they're actually resolved and only obscure the view)
