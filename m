From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] still: init at 0.0.9
Date: Sat, 09 May 2026 15:18:43 +0000
Message-ID: <518410.rc3213339745@nixpkgs.nixlore.dev>
In-Reply-To: <518410.rc3213337547@nixpkgs.nixlore.dev>
References: <518410@nixpkgs.nixlore.dev> <518410.rc3213337547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518410#discussion_r3213339745
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/still/package.nix b/pkgs/by-name/st/still/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    wayland
> +    wayland-protocols
> +  ];
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  postInstallPhase = ''

corrected
