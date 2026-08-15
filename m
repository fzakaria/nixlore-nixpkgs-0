From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toppra: init at 0.6.9
Date: Sat, 15 Aug 2026 09:55:17 +0000
Message-ID: <518648.rc3789116304@nixpkgs.nixlore.dev>
In-Reply-To: <518648.patch.9f6997fd985a@nixpkgs.nixlore.dev>
References: <518648@nixpkgs.nixlore.dev> <518648.patch.9f6997fd985a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518648#discussion_r3789116304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toppra/package.nix b/pkgs/by-name/to/toppra/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  sourceRoot = "source/cpp";
> +
> +  # fix ld: cannot open output file
> +  # /build/source/toppra/toppra/cpp/toppra_int.cpython-313-x86_64-linux-gnu.so:
> +  # No such file or directory
> +  postPatch = ''
> +    substituteInPlace bindings/CMakeLists.txt --replace-fail \

Not sure if we can upstream this
