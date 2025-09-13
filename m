From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pluginval: init at 1.0.4
Date: Sat, 13 Sep 2025 13:01:55 +0000
Message-ID: <442616.rc2346585482@nixpkgs.nixlore.dev>
In-Reply-To: <442616.patch.8d665b5b7aa2@nixpkgs.nixlore.dev>
References: <442616@nixpkgs.nixlore.dev> <442616.patch.8d665b5b7aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442616#discussion_r2346585482
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/pluginval/package.nix b/pkgs/by-name/pl/pluginval/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    libepoxy
> +    libXtst
> +    sqlite
> +    ladspaH
> +  ];
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Debug"
> +  ];

Remove this, we don't want to build debug versions by default.
