From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nirius: init at 0.4.3
Date: Wed, 20 Aug 2025 15:22:15 +0000
Message-ID: <435170.rc2288525048@nixpkgs.nixlore.dev>
In-Reply-To: <435170.rc2286979096@nixpkgs.nixlore.dev>
References: <435170@nixpkgs.nixlore.dev> <435170.rc2286979096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435170#discussion_r2288525048
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nirius/package.nix b/pkgs/by-name/ni/nirius/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  cargoHash = "sha256-8Io3edeWvgb7LXEmXG2l2ESTLBeltHliyG8dD71j2K0=";
> +
> +  meta = with lib; {
> +    description = "Utility commands for the niri wayland compositor";
> +    mainProgram = "nirius";
> +    homepage = "https://git.sr.ht/~tsdh/nirius";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ tylerjl ];

Oops, forgot about that, thanks for catching it. Forced-push squashed change in https://github.com/NixOS/nixpkgs/commit/65f7f121677a0aca27537705b173ed1441e71bb4
