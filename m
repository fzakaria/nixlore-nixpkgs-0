From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microhs: init at 0.14.21.0
Date: Wed, 05 Nov 2025 13:43:43 +0000
Message-ID: <458599.rc2494567419@nixpkgs.nixlore.dev>
In-Reply-To: <458599.rc2494082828@nixpkgs.nixlore.dev>
References: <458599@nixpkgs.nixlore.dev> <458599.rc2494082828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458599#discussion_r2494567419
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microhs/test-hello-world.nix b/pkgs/by-name/mi/microhs/test-hello-world.nix
> @@ -0,0 +1,44 @@
> [...]
> +      echo "Failed to execute ($?)"
> +      exit 1
> +    fi
> +    if [[ "$ExeOutput" != *"Hello World"* ]]; then
> +      echo "Bad output ($ExeOutput)"
> +      exit 1
> +    fi
> +    echo "Hello world program compiled and executed ok"

I hadn't realised that `set -e` was on in these scripts, so I was worried about losing the error. Have changed!
