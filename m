From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ossim: init at 2.12.0
Date: Fri, 09 Jan 2026 08:24:23 +0000
Message-ID: <477774.rc2675281249@nixpkgs.nixlore.dev>
In-Reply-To: <477774.patch.e6d4e167569f@nixpkgs.nixlore.dev>
References: <477774@nixpkgs.nixlore.dev> <477774.patch.e6d4e167569f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477774#discussion_r2675281249
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ossim/package.nix b/pkgs/by-name/os/ossim/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    libjpeg
> +    libtiff
> +    proj
> +    sqlite
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_OSSIM_TESTS" false)

Would you mind adding note why tests are disabled ? Thanks
