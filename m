From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hypr{launcher,pwcenter,toolkit,wire}: init at 0.1.0
Date: Tue, 21 Oct 2025 12:34:51 +0000
Message-ID: <453264.rc2448037657@nixpkgs.nixlore.dev>
In-Reply-To: <453264.patch.64fbca78da7d@nixpkgs.nixlore.dev>
References: <453264@nixpkgs.nixlore.dev> <453264.patch.64fbca78da7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453264#discussion_r2448037657
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlauncher/package.nix b/pkgs/by-name/hy/hyprlauncher/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    hyprwire
> +    libdrm
> +    libqalculate
> +    libxkbcommon
> +    pixman
> +  ];
> +
> +  meta = with lib; {

Since you are already prepending `lib.` to the teams attribute, you might as well prepend it to the license as well and drop `with lib`.

Same thing for the other packages.
