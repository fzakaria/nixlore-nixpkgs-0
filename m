From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yaru-theme: revert removal and remove gtk-engine-murrine dependency
Date: Fri, 31 Jul 2026 16:25:00 +0000
Message-ID: <547796.rc3691849993@nixpkgs.nixlore.dev>
In-Reply-To: <547796.patch.184408a04a87@nixpkgs.nixlore.dev>
References: <547796@nixpkgs.nixlore.dev> <547796.patch.184408a04a87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547796#discussion_r3691849993
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaru-theme/package.nix b/pkgs/by-name/ya/yaru-theme/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  buildInputs = [
> +    gtk3
> +    gnome-themes-extra
> +  ];
> +  propagatedBuildInputs = [
> +    humanity-icon-theme
> +    hicolor-icon-theme
> +  ];

Is it really necessary to hardcode these or can it be safely assumed that the user can supply the icon theme of their choosing?
