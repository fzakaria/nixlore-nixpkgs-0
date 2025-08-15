From: "Joelgranados" <Joelgranados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvfn: init at 5.1.0
Date: Fri, 15 Aug 2025 08:39:27 +0000
Message-ID: <433639.rc2278543823@nixpkgs.nixlore.dev>
In-Reply-To: <433639.rc2276504532@nixpkgs.nixlore.dev>
References: <433639@nixpkgs.nixlore.dev> <433639.rc2276504532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433639#discussion_r2278543823
X-GitHub-Login: Joelgranados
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

this should be addressed
