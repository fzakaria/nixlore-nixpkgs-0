From: "Kruziikrel13" <Kruziikrel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprqt6engine: init at 0.1.0
Date: Mon, 06 Oct 2025 02:53:25 +0000
Message-ID: <437798.rc2404835582@nixpkgs.nixlore.dev>
In-Reply-To: <437798.rc2404826572@nixpkgs.nixlore.dev>
References: <437798@nixpkgs.nixlore.dev> <437798.rc2404826572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437798#discussion_r2404835582
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprqt6engine/package.nix b/pkgs/by-name/hy/hyprqt6engine/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    hyprutils
> +    hyprlang
> +    hyprland-qt-support
> +    qt6.qtbase
> +    kdePackages.kiconthemes

yep, looks like not all deps here were actually required
