From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clashmi: init at 1.0.12.162
Date: Mon, 03 Nov 2025 10:28:48 +0000
Message-ID: <458012.rc2486003073@nixpkgs.nixlore.dev>
In-Reply-To: <458012.patch.a87bb5ad8dc8@nixpkgs.nixlore.dev>
References: <458012@nixpkgs.nixlore.dev> <458012.patch.a87bb5ad8dc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458012#discussion_r2486003073
X-GitHub-Login: acid-bong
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

how do these two fit together?
