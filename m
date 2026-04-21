From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kloak: init at 0.7.8-1
Date: Tue, 21 Apr 2026 01:10:39 +0000
Message-ID: <507060.rc3114480709@nixpkgs.nixlore.dev>
In-Reply-To: <507060.rc3114441467@nixpkgs.nixlore.dev>
References: <507060@nixpkgs.nixlore.dev> <507060.rc3114441467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507060#discussion_r3114480709
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/kloak/package.nix b/pkgs/by-name/kl/kloak/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    libinput
> +    wayland
> +    libxkbcommon
> +  ];
> +
> +  patches = [
> +    # patch kloak for wlroots environments that error on 0 dimension without anchors
> +    # upstream issue: https://github.com/Whonix/kloak/issues/13

Thanks @SuperSandro2000, updated this!
