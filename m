From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imageglass: init at 10.0.5.825
Date: Fri, 28 Aug 2026 15:00:10 +0000
Message-ID: <556549.rc3881627168@nixpkgs.nixlore.dev>
In-Reply-To: <556549.patch.86f0f81d7526@nixpkgs.nixlore.dev>
References: <556549@nixpkgs.nixlore.dev> <556549.patch.86f0f81d7526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556549#discussion_r3881627168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imageglass/package.nix b/pkgs/by-name/im/imageglass/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +    libsm
> +    libxi
> +    libxcursor
> +    libxext
> +    libxrandr
> +  ];
> +
> +  runtimeDeps = [

This is a complete duplication of buildInputs. You are sure that we need everything here? normally nix scans the build shared objects and firgures those out.
