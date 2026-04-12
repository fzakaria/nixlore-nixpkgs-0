From: "t-monaghan" <t-monaghan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multi-gitter: init at 0.63.0
Date: Sun, 12 Apr 2026 06:40:33 +0000
Message-ID: <508523.rc3069099445@nixpkgs.nixlore.dev>
In-Reply-To: <508523.rc3065285938@nixpkgs.nixlore.dev>
References: <508523@nixpkgs.nixlore.dev> <508523.rc3065285938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508523#discussion_r3069099445
X-GitHub-Login: t-monaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multi-gitter/package.nix b/pkgs/by-name/mu/multi-gitter/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    repo = "multi-gitter";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Uwq6xHOb8LvWdbkxbOVxE6O6o89O+ZGLgGeDFhj2/2s=";
> +  };
> +
> +  vendorHash = "sha256-1D8OUCxp6ATmomWHbrtAk+pA18GOGytN6voS/ywk6Ak=";
> +
> +  excludedPackages = [

good catch, I've added this in
