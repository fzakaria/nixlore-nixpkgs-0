From: "ezratweaver" <ezratweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adw-bluetooth: init at 1.0.0
Date: Wed, 03 Dec 2025 18:41:42 +0000
Message-ID: <467511.rc2586227581@nixpkgs.nixlore.dev>
In-Reply-To: <467511.rc2586210127@nixpkgs.nixlore.dev>
References: <467511@nixpkgs.nixlore.dev> <467511.rc2586210127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467511#discussion_r2586227581
X-GitHub-Login: ezratweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adw-bluetooth/package.nix b/pkgs/by-name/ad/adw-bluetooth/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    gjs
> +    libadwaita
> +  ];
> +
> +  meta = {
> +    description = "GNOME Inspired LibAdwaita Bluetooth Applet";
> +    homepage = "https://github.com/ezratweaver/adw-bluetooth";
> +    license = lib.licenses.gpl3Only;

Oops 😅
