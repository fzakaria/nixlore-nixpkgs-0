From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stochos: init at 0.2.0
Date: Wed, 01 Apr 2026 07:56:24 +0000
Message-ID: <504208.rc3020439700@nixpkgs.nixlore.dev>
In-Reply-To: <504208.patch.4293b82af418@nixpkgs.nixlore.dev>
References: <504208@nixpkgs.nixlore.dev> <504208.patch.4293b82af418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504208#discussion_r3020439700
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stochos/package.nix b/pkgs/by-name/st/stochos/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = lib.optional withWayland pkg-config;
> +  buildInputs = lib.optional withWayland wayland;
> +
> +  meta = {
> +    description = "Keyboard-driven mouse control overlay for Wayland and X11";
> +    homepage = "https://github.com/museslabs/stochos";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ mrmebelman ];

Could you please also add me as a maintainer for this?
