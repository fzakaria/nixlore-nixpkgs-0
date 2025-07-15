From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plwm: init at 0.5
Date: Tue, 15 Jul 2025 22:20:14 +0000
Message-ID: <425585.rc2208821297@nixpkgs.nixlore.dev>
In-Reply-To: <425585.patch.33b4f6098aec@nixpkgs.nixlore.dev>
References: <425585@nixpkgs.nixlore.dev> <425585.patch.33b4f6098aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425585#discussion_r2208821297
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plwm/package.nix b/pkgs/by-name/pl/plwm/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/Seeker04/plwm/";
> +    description = "An X11 window manager written in Prolog";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ timow ];
> +    inherit (libX11.meta) platforms;
> +    mainProgram = "plwm";
> +  };

Drop the `with lib` on top, use lib.maintainers and lib.licenses instead
