From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emgucv: init at 4.13.0, uvtools: init at 7.0.3
Date: Mon, 12 Oct 2026 22:46:37 +0000
Message-ID: <565611.rc4253003816@nixpkgs.nixlore.dev>
In-Reply-To: <565611.patch.d7f605a5aea0@nixpkgs.nixlore.dev>
References: <565611@nixpkgs.nixlore.dev> <565611.patch.d7f605a5aea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565611#discussion_r4253003816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emgucv/package.nix b/pkgs/by-name/em/emgucv/package.nix
> @@ -0,0 +1,246 @@
> [...]
> +    libwebp
> +    openjpeg
> +    zlib
> +  ];
> +
> +  # Follows platforms/ubuntu/24.04/cmake_configure's "mini" profile, the one
> +  # upstream publishes as the Emgu.CV.runtime.mini.* NuGet packages: OpenCV is
> +  # linked statically into libcvextern.so and the modules below are left out.

```suggestion
  # upstream publishes as the Emgu.CV.runtime.mini.* NuGet packages.
```
