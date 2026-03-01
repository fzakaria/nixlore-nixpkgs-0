From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nautilus-admin-gtk4: init at 1.2.0
Date: Sun, 01 Mar 2026 20:49:23 +0000
Message-ID: <489094.rc2869786757@nixpkgs.nixlore.dev>
In-Reply-To: <489094.patch.8e3d6c3308eb@nixpkgs.nixlore.dev>
References: <489094@nixpkgs.nixlore.dev> <489094.patch.8e3d6c3308eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489094#discussion_r2869786757
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nautilus-admin-gtk4/package.nix b/pkgs/by-name/na/nautilus-admin-gtk4/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Extension for Nautilus to do administrative operations";
> +    homepage = "https://github.com/MacTavishAO/nautilus-admin-gtk4";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = [ ];

do you want to become a maintainer here?
