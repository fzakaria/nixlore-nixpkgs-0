From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Tue, 22 Sep 2026 20:50:45 +0000
Message-ID: <563730.rc4076364025@nixpkgs.nixlore.dev>
In-Reply-To: <563730.patch.feaaaaedcf3f@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev> <563730.patch.feaaaaedcf3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#discussion_r4076364025
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rhine/package.nix b/pkgs/by-name/rh/rhine/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  passthru = {
> +    providedSessions = [ "rhine" ];
> +  };
> +
> +  meta = {
> +    homepage = "https://codeberg.org/sivecano/rhine";
> +    description = "window manager for river supporting multiple layouts and awesome animations";
> +    maintainers = with lib.maintainers; [ OulipianSummer ];

Feel free to add me; I use this. (Though currently only sporadically active.)
