From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragon-media-backend: init at 0.90.1
Date: Mon, 02 Nov 2026 05:59:38 +0000
Message-ID: <582084.rc4439335488@nixpkgs.nixlore.dev>
In-Reply-To: <582084.rc4439277541@nixpkgs.nixlore.dev>
References: <582084@nixpkgs.nixlore.dev> <582084.rc4439277541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582084#discussion_r4439335488
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragon-media-backend/package.nix b/pkgs/by-name/dr/dragon-media-backend/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    kdePackages.extra-cmake-modules

I'm not familiar with it to know, though I suppose on hindsight it makes sense something cmake-wise would be in native build inputs
