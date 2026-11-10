From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart_1_0: 1.0.0 -> 1.1.1; stalwart_1_0.webui: 2.0.0 -> 2.0.5; stalwart_1_0.spam-filter: 3.0.3 -> 3.0.4; stalwart_1_0: rename to `stalwart_1`; stalwart_1_0.webui: rename to `stalwart_1.webui`; stalwart_1_0.spam-filter: rename to `stalwart_1.spam-filter`
Date: Tue, 10 Nov 2026 01:42:49 +0000
Message-ID: <582349.rc4520172079@nixpkgs.nixlore.dev>
In-Reply-To: <582349.patch.54c8b4ff25c3@nixpkgs.nixlore.dev>
References: <582349@nixpkgs.nixlore.dev> <582349.patch.54c8b4ff25c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582349#discussion_r4520172079
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_1_0/package.nix b/pkgs/by-name/st/stalwart_1_0/package.nix
> @@ -1,41 +1,44 @@
> [...]
> +    hash = "sha256-/HtAf1QkWz84Zv6vfLOhFVLDsdNlUucchMzDJC/GlE8=";
>    };
>  
> -  cargoHash = "sha256-iGbpHgtLvKBO/YUB0LOuxRRIny9RONkTNpMjjOvWI2M=";
> +  cargoHash = "sha256-pbEwTTQm3NpsF8QKz6Q7TBOLC2Pl94HUyioYdTHYBL8=";
>  
>    env = {
> +    # Prefer system over vendor libraries to make it easier to patch/fix security vulnerabilities

This line is no longer relevant.
