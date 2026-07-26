From: "ArikRahman" <ArikRahman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jank: init at 0.1.0
Date: Sun, 26 Jul 2026 00:30:43 +0000
Message-ID: <543118.rc3651356980@nixpkgs.nixlore.dev>
In-Reply-To: <543118.rc3651023696@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev> <543118.rc3651023696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118#discussion_r3651356980
X-GitHub-Login: ArikRahman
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

I do, thanks for the reference! I kept getting error at first. This will help a ton.
