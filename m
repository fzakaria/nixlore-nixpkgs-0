From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedpl: init at 2022.11.1
Date: Mon, 27 Apr 2026 15:39:17 +0000
Message-ID: <513438.rc3148484177@nixpkgs.nixlore.dev>
In-Reply-To: <513438.patch.3a51643c664b@nixpkgs.nixlore.dev>
References: <513438@nixpkgs.nixlore.dev> <513438.patch.3a51643c664b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513438#discussion_r3148484177
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedpl/package.nix b/pkgs/by-name/on/onedpl/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  buildInputs = [
> +    intel-llvm # Workaround; can be removed once https://github.com/NixOS/nixpkgs/pull/513506 gets merged

Please remove this now that #513506 is merged.
