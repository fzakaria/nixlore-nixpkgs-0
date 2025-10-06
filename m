From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moxnotify: init at 0.1.0
Date: Mon, 06 Oct 2025 04:43:34 +0000
Message-ID: <448405.rc2404919512@nixpkgs.nixlore.dev>
In-Reply-To: <448405.rc2404641904@nixpkgs.nixlore.dev>
References: <448405@nixpkgs.nixlore.dev> <448405.rc2404641904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448405#discussion_r2404919512
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moxnotify/package.nix b/pkgs/by-name/mo/moxnotify/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    sqlite
> +    fontconfig
> +    freetype
> +    libclang.lib
> +  ];
> +
> +  # Set LIBCLANG_PATH for bindgen
> +  LIBCLANG_PATH = "${libclang.lib}/lib";

done
