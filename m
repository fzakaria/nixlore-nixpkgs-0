From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvfn: init at 5.1.0
Date: Fri, 15 Aug 2025 09:40:53 +0000
Message-ID: <433639.rc2278699247@nixpkgs.nixlore.dev>
In-Reply-To: <433639.rc2276504532@nixpkgs.nixlore.dev>
References: <433639@nixpkgs.nixlore.dev> <433639.rc2276504532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433639#discussion_r2278699247
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvfn/package.nix b/pkgs/by-name/li/libvfn/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    '';
> +    homepage = "https://github.com/SamsungDS/libvfn";
> +    license = lib.licenses.lgpl21Plus;
> +    maintainers = with lib.maintainers; [ joelgranados ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

I suggest setting platforms to be `lib.platforms.linux`, and then if you discover one doesn't work, add that platform to `badPlatforms`.
