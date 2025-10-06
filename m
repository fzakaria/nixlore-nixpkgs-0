From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wpewebkit: init at 2.50.4
Date: Mon, 06 Oct 2025 15:03:05 +0000
Message-ID: <449108.rc2406862388@nixpkgs.nixlore.dev>
In-Reply-To: <449108.patch.b37091ea4b8a@nixpkgs.nixlore.dev>
References: <449108@nixpkgs.nixlore.dev> <449108.patch.b37091ea4b8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449108#discussion_r2406862388
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpewebkit/package.nix b/pkgs/by-name/wp/wpewebkit/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +    "-DUSE_LIBBACKTRACE=OFF"
> +  ];
> +
> +  meta = with lib; {
> +    description = "WPE WebKit port optimized for embedded devices";
> +    homepage = "https://wpewebkit.org";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ matthewbauer ];

Why not add yourself?
