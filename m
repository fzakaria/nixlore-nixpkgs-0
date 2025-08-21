From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mhabit: init at 1.21.0+118
Date: Thu, 21 Aug 2025 02:35:55 +0000
Message-ID: <426803.rc2289716777@nixpkgs.nixlore.dev>
In-Reply-To: <426803.patch.1fa644d711e1@nixpkgs.nixlore.dev>
References: <426803@nixpkgs.nixlore.dev> <426803.patch.1fa644d711e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426803#discussion_r2289716777
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mh/mhabit/package.nix b/pkgs/by-name/mh/mhabit/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    substituteInPlace pubspec.yaml \
> +      --replace-fail "generate: true" "generate: false"
> +  '';
> +
> +  preBuild = ''
> +    substituteInPlace pubspec.yaml \
> +      --replace-fail "generate: false" "generate: true"
> +  '';

shoudle be fixed in master
