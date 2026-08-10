From: "plrigaux" <plrigaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sysd-manager: init at 2.20.10
Date: Mon, 10 Aug 2026 13:15:39 +0000
Message-ID: <550950.rc3749806890@nixpkgs.nixlore.dev>
In-Reply-To: <550950.rc3746352282@nixpkgs.nixlore.dev>
References: <550950@nixpkgs.nixlore.dev> <550950.rc3746352282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550950#discussion_r3749806890
X-GitHub-Login: plrigaux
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
> +  doCheck = false;

There are limited tests, but not relevant for this distribution. My first goal was to make the nix package works.
