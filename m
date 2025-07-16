From: "timow" <timow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plwm: init at 0.5
Date: Wed, 16 Jul 2025 05:22:55 +0000
Message-ID: <425585.rc2209251806@nixpkgs.nixlore.dev>
In-Reply-To: <425585.rc2208821297@nixpkgs.nixlore.dev>
References: <425585@nixpkgs.nixlore.dev> <425585.rc2208821297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425585#discussion_r2209251806
X-GitHub-Login: timow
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

Updated accordingly.
