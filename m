From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clashmi: init at 1.0.12.162
Date: Mon, 03 Nov 2025 10:40:53 +0000
Message-ID: <458012.rc2486035637@nixpkgs.nixlore.dev>
In-Reply-To: <458012.rc2486003073@nixpkgs.nixlore.dev>
References: <458012@nixpkgs.nixlore.dev> <458012.rc2486003073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458012#discussion_r2486035637
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clashmi/package.nix b/pkgs/by-name/cl/clashmi/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  meta = {
> +    changelog = "https://github.com/KaringX/clashmi/releases/tag/v${finalAttrs.version}";
> +    description = "mihomo (clash.meta) graphical user interface based on Flutter";
> +    homepage = "https://github.com/KaringX/clashmi";
> +    license = with lib.licenses; [
> +      gpl3Plus
> +      unfree
> +    ];

Some packages are not open source. https://github.com/KaringX/clashmi/blob/12e9b97449b37f122de2106da968887aea385870/pubspec.yaml#L101
