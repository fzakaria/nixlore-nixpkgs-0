From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zagel: init at 0.3.0
Date: Mon, 11 May 2026 16:19:53 +0000
Message-ID: <493906.rc3220450873@nixpkgs.nixlore.dev>
In-Reply-To: <493906.patch.9ea937e10c40@nixpkgs.nixlore.dev>
References: <493906@nixpkgs.nixlore.dev> <493906.patch.9ea937e10c40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493906#discussion_r3220450873
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zagel/package.nix b/pkgs/by-name/za/zagel/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    libxinerama
> +    libxkbcommon
> +    libxrandr
> +    wayland
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [ udev ];
> +
> +  meta = {

New packages without maintainers are not accepted; please add yourself in a separate commit by following the instructions in [maintainers/README.md](https://github.com/NixOS/nixpkgs/tree/master/maintainers/README.md).
