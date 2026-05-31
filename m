From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] glycin-thumbnailer: init at 2.1.1
Date: Sun, 31 May 2026 23:13:24 +0000
Message-ID: <503377.rc3331088496@nixpkgs.nixlore.dev>
In-Reply-To: <503377.rc3113544685@nixpkgs.nixlore.dev>
References: <503377@nixpkgs.nixlore.dev> <503377.rc3113544685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503377#discussion_r3331088496
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glycin-thumbnailer/package.nix b/pkgs/by-name/gl/glycin-thumbnailer/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  meta = {
> +    description = "Glycin thumbnailers for several formats";
> +    homepage = "https://gitlab.gnome.org/GNOME/glycin";
> +    changelog = "https://gitlab.gnome.org/GNOME/glycin/-/tags/${finalAttrs.version}";
> +    license = with lib.licenses; [
> +      mpl20 # or
> +      lgpl21Plus
> +    ];

Changed my mind
