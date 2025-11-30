From: "cilki" <cilki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workset: init at 0.2.1
Date: Sun, 30 Nov 2025 15:40:40 +0000
Message-ID: <465445.rc2573970471@nixpkgs.nixlore.dev>
In-Reply-To: <465445.rc2573597565@nixpkgs.nixlore.dev>
References: <465445@nixpkgs.nixlore.dev> <465445.rc2573597565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465445#discussion_r2573970471
X-GitHub-Login: cilki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/workset/package.nix b/pkgs/by-name/wo/workset/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    hash = "sha256-QPptJEeeyylSyC6RA1yRSPF7M81AGop/NYHJsTHFwkw=";
> +  };
> +
> +  cargoHash = "sha256-bPpl68bCJZE+xsmiT8uOpA//++rZRZO09rS7AepwzCw=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  doCheck = false;

I re-enabled the tests. I was just missing `git` in `nativeBuildInputs`.
