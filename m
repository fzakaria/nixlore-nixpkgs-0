From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autokey-wayland: init at 0.97.4
Date: Tue, 24 Mar 2026 22:10:40 +0000
Message-ID: <502762.rc2984565414@nixpkgs.nixlore.dev>
In-Reply-To: <502762.patch.529ae2bbbd17@nixpkgs.nixlore.dev>
References: <502762@nixpkgs.nixlore.dev> <502762.patch.529ae2bbbd17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502762#discussion_r2984565414
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autokey-wayland/package.nix b/pkgs/by-name/au/autokey-wayland/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Desktop automation utility for Linux with Wayland support";
> +    homepage = "https://github.com/dlk3/autokey-wayland";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ ];

Please add your self as a maintainer.

https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer
