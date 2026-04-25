From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Sat, 25 Apr 2026 19:22:44 +0000
Message-ID: <507754.rc3142449218@nixpkgs.nixlore.dev>
In-Reply-To: <507754.rc3141866650@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.rc3141866650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3142449218
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,260 @@
> [...]
> +        }"
> +        --prefix LD_LIBRARY_PATH : "${
> +          lib.makeLibraryPath [
> +            vulkan-loader
> +            onnxruntime
> +          ]
> +        }"
> +      )

Please commit this! And at this point it might be worth checking a lot of them, nix is very good at adding them auto.
