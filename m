From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lark-oapi: init at 1.6.8
Date: Sun, 14 Jun 2026 13:50:37 +0000
Message-ID: <531542.rc3409637548@nixpkgs.nixlore.dev>
In-Reply-To: <531542.rc3409399671@nixpkgs.nixlore.dev>
References: <531542@nixpkgs.nixlore.dev> <531542.rc3409399671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531542#discussion_r3409637548
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lark-oapi/default.nix b/pkgs/development/python-modules/lark-oapi/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    httpx
> +  ];
> +
> +  # websockets in nixpkgs is 16.0 but wheel metadata says <16
> +  # Remove from metadata check but keep in dependencies
> +  pythonRemoveDeps = [ "websockets" ];
> +
> +  doCheck = false;

Added comment: `# no tests included in source`.
