From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jank: init at 0.1.0
Date: Sat, 25 Jul 2026 21:00:49 +0000
Message-ID: <543118.rc3651023696@nixpkgs.nixlore.dev>
In-Reply-To: <543118.patch.ea0bc2ad8c12@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev> <543118.patch.ea0bc2ad8c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118#discussion_r3651023696
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    popd
> +  '';
> +
> +  meta = with lib; {
> +    description = "The native Clojure dialect hosted on LLVM with seamless C++ interop";
> +    homepage = "https://jank-lang.org";
> +    license = licenses.mpl20;
> +    maintainers = [ ];

Do you want to maintain this project?  If so, it's not that hard- see [`maintainers/README.md`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer) for details.
