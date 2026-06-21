From: "ZainKergaye" <ZainKergaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypaper-engine: init at 3.0.0
Date: Sun, 21 Jun 2026 22:26:33 +0000
Message-ID: <527401.rc3449152548@nixpkgs.nixlore.dev>
In-Reply-To: <527401.rc3408575125@nixpkgs.nixlore.dev>
References: <527401@nixpkgs.nixlore.dev> <527401.rc3408575125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527401#discussion_r3449152548
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waypaper-engine/package.nix b/pkgs/by-name/wa/waypaper-engine/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +    inherit version src;
> +
> +    sourceRoot = "${finalAttrs.src.name}/daemon";
> +
> +    patches = [
> +      ./0002-fix-awww-require-WAYLAND_DISPLAY.patch
> +      ./0003-fix-core-persist-active-backend-config-when-already.patch
> +    ];

No these patches are from @phanirithvij
