From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mew: init at 1.0-unstable-2025-06-20
Date: Thu, 20 Nov 2025 05:20:31 +0000
Message-ID: <463370.rc2544374135@nixpkgs.nixlore.dev>
In-Reply-To: <463370.rc2544366875@nixpkgs.nixlore.dev>
References: <463370@nixpkgs.nixlore.dev> <463370.rc2544366875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463370#discussion_r2544374135
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mew/package.nix b/pkgs/by-name/me/mew/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +  buildInputs = [
> +    pixman
> +    kdePackages.wayland
> +    kdePackages.wayland-protocols

I shall try
