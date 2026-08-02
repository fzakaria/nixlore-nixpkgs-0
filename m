From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracula-theme: reinstate at 4.0.0-unstable
Date: Sun, 02 Aug 2026 10:49:15 +0000
Message-ID: <548380.rc3698750470@nixpkgs.nixlore.dev>
In-Reply-To: <548380.patch.7d5335b38ff8@nixpkgs.nixlore.dev>
References: <548380@nixpkgs.nixlore.dev> <548380.patch.7d5335b38ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548380#discussion_r3698750470
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dracula-theme/package.nix b/pkgs/by-name/dr/dracula-theme/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    rev = "1188c8eabdfc33c42738862b91caf7fab884c767";
> +    hash = "sha256-Z3dMgkk5SvpCWjxdm8hd5FBeEvq0uCJuj3zC5boQEdk=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/themes/${themeName}
> +    cp -a {assets,cinnamon,gnome-shell,gtk-2.0,gtk-3.0,gtk-3.20,gtk-4.0,index.theme,metacity-1,unity,xfwm4} $out/share/themes/${themeName}

🤔 Is it still necessary to keep the `gtk-2.0` folder?
