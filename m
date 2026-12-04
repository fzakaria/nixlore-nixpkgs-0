From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Fri, 04 Dec 2026 22:39:21 +0000
Message-ID: <432725.rc4806831668@nixpkgs.nixlore.dev>
In-Reply-To: <432725.rc2266165193@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev> <432725.rc2266165193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#discussion_r4806831668
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-CY+W1jWIkszKwKuLgKmJpZMXHn0RnueMHFSDhOXIzLg=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    gz-cmake
> +  ];

@Guelakais just checking that the removal of the `postInstall` was intentional, and that this has been fully tested in an environment that does not have `ruby` in its `PATH`
