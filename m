From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add rust-based minecraft proxies
Date: Thu, 19 Mar 2026 08:00:09 +0000
Message-ID: <501025.rc2958427078@nixpkgs.nixlore.dev>
In-Reply-To: <501025.rc2958375877@nixpkgs.nixlore.dev>
References: <501025@nixpkgs.nixlore.dev> <501025.rc2958375877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501025#discussion_r2958427078
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minecraft-rust-proxy/package.nix b/pkgs/by-name/mi/minecraft-rust-proxy/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  cargoHash = "sha256-l3Xq1lD1iR/KHdO3omhBU/8mwMfTFoypPOxE7ow1aCs=";
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "A high-performance Minecraft Java Edition TCP proxy server built with Rust.";
> +    homepage = "https://github.com/Rumiko7125/minectaft_rust_proxy";
> +    changelog = "https://github.com/Rumiko7125/minectaft_rust_proxy/releases/tag/v${finalAttrs.version}";
> +    license = with lib.licenses; [ mit ];

Oops, my bad, I didn’t notice that upstream includes their license at the bottom of the `README.md`. You can ignore this comment :)
