From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goldfish: init at 17.11.20
Date: Wed, 08 Oct 2025 13:31:15 +0000
Message-ID: <427863.rc2413875602@nixpkgs.nixlore.dev>
In-Reply-To: <427863.patch.333ee82a8417@nixpkgs.nixlore.dev>
References: <427863@nixpkgs.nixlore.dev> <427863.patch.333ee82a8417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427863#discussion_r2413875602
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isocline/package.nix b/pkgs/by-name/is/isocline/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    in
> +    ''
> +      runHook preInstall
> +
> +      install -d "$out/lib" "$out/bin" "$out/include"
> +      install -Dm644 libisocline.a $out/lib
> +      install -Dm644 $src/include/*.h $out/include
> +      install -Dm755 example${suffix} $out/bin/isocline_demo

Will windows be happy if you remove the suffix?
