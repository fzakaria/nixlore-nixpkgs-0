From: "kqr" <kqr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] le: init at 1.16.8
Date: Thu, 04 Sep 2025 11:25:07 +0000
Message-ID: <439801.rc2321729169@nixpkgs.nixlore.dev>
In-Reply-To: <439801.rc2321509227@nixpkgs.nixlore.dev>
References: <439801@nixpkgs.nixlore.dev> <439801.rc2321509227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439801#discussion_r2321729169
X-GitHub-Login: kqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/le/package.nix b/pkgs/by-name/le/le/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "lavv17";
> +    repo = "le";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-1V/IuvrqaqX4weRJnkY0JTMEhnB6hZCWuXtxlMl/6LU=";
> +  };
> +

Would that be adding the attribute

    passthru.updateScript = nix-update-script { };

?
