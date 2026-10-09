From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Fri, 09 Oct 2026 07:23:09 +0000
Message-ID: <571418.rc4227695563@nixpkgs.nixlore.dev>
In-Reply-To: <571418.rc4222791184@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.rc4222791184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4227695563
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    libxi
> +    wayland
> +    vulkan-loader
> +  ];
> +in
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "photocraft";
> +  version = "0.3.0";

Thanks :)
