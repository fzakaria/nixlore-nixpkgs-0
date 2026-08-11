From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sysd-manager: init at 2.20.10
Date: Tue, 11 Aug 2026 14:03:06 +0000
Message-ID: <550950.rc3758634168@nixpkgs.nixlore.dev>
In-Reply-To: <550950.patch.5b5962bc0e97@nixpkgs.nixlore.dev>
References: <550950@nixpkgs.nixlore.dev> <550950.patch.5b5962bc0e97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550950#discussion_r3758634168
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysd-manager/package.nix b/pkgs/by-name/sy/sysd-manager/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    gtksourceview5
> +    systemd
> +    gettext
> +    glib
> +    gsettings-desktop-schemas
> +  ];
> +
> +  doCheck = true;

enabled by default iirc
