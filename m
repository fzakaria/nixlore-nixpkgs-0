From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chameleos: init at 0.1.2
Date: Sun, 14 Dec 2025 10:09:17 +0000
Message-ID: <468753.rc2616893666@nixpkgs.nixlore.dev>
In-Reply-To: <468753.rc2616869885@nixpkgs.nixlore.dev>
References: <468753@nixpkgs.nixlore.dev> <468753.rc2616869885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468753#discussion_r2616893666
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chameleos/package.nix b/pkgs/by-name/ch/chameleos/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    wayland
> +    wayland-protocols
> +    mesa
> +    libglvnd

Also `mesa`
