From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mew: init at 1.0-unstable-2025-06-20
Date: Thu, 27 Nov 2025 13:01:58 +0000
Message-ID: <463370.rc2568583609@nixpkgs.nixlore.dev>
In-Reply-To: <463370.patch.935631dc4dc6@nixpkgs.nixlore.dev>
References: <463370@nixpkgs.nixlore.dev> <463370.patch.935631dc4dc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463370#discussion_r2568583609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mew/package.nix b/pkgs/by-name/me/mew/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  buildInputs = [
> +    fcft
> +    libxkbcommon
> +    pixman
> +    wayland
> +    wayland-protocols
> +    wayland-scanner

I think scanner went into nativeBuildInputs for cross
