From: "enderbsd" <enderbsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autokey-wayland: init at 0.97.4
Date: Thu, 16 Apr 2026 20:37:08 +0000
Message-ID: <502762.rc3096223574@nixpkgs.nixlore.dev>
In-Reply-To: <502762.rc2984549382@nixpkgs.nixlore.dev>
References: <502762@nixpkgs.nixlore.dev> <502762.rc2984549382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502762#discussion_r3096223574
X-GitHub-Login: enderbsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autokey-wayland/package.nix b/pkgs/by-name/au/autokey-wayland/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +  meta = {
> +    description = "Desktop automation utility for Linux with Wayland support";
> +    homepage = "https://github.com/dlk3/autokey-wayland";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ ];
> +    platforms = lib.platforms.linux;
> +    mainProgram = "autokey-qt";

I would agree, however this one is a fork of the normal autokey
https://github.com/autokey/autokey
https://github.com/dlk3/autokey-wayland

Maybe it should be called autokey-wayland?
