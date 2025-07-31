From: "pabloaul" <pabloaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsfg-vk{-ui}: init at 1.0.0
Date: Thu, 31 Jul 2025 00:54:09 +0000
Message-ID: <429715.rc2244125769@nixpkgs.nixlore.dev>
In-Reply-To: <429715.rc2244122863@nixpkgs.nixlore.dev>
References: <429715@nixpkgs.nixlore.dev> <429715.rc2244122863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429715#discussion_r2244125769
X-GitHub-Login: pabloaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsfg-vk/package.nix b/pkgs/by-name/ls/lsfg-vk/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    cmake
> +  ];
> +
> +  buildInputs = [
> +    vulkan-headers
> +  ];
> +
> +  meta = with lib; {

yup I noticed that, that's why I drafted
