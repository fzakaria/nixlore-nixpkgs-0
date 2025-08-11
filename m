From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Mon, 11 Aug 2025 10:13:44 +0000
Message-ID: <432725.rc2266244048@nixpkgs.nixlore.dev>
In-Reply-To: <432725.rc2266165193@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev> <432725.rc2266165193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#discussion_r2266244048
X-GitHub-Login: yzhou216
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

Because `$out/bin/gz` is a Ruby script, so we need to ensure the `ruby` interpreter executable is available in `PATH` at runtime.
