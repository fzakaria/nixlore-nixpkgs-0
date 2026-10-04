From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Sun, 04 Oct 2026 18:01:27 +0000
Message-ID: <491344.rc4178713985@nixpkgs.nixlore.dev>
In-Reply-To: <491344.rc2818216613@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.rc2818216613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r4178713985
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,284 @@
> [...]
> +    meta = {
> +      description = "The elegant, powerful, and open-source mod manager from Nexus Mods";
> +      homepage = "https://www.nexusmods.com/about/vortex/";
> +      changelog = "https://github.com/Nexus-Mods/Vortex/releases/tag/v${finalAttrs.version}";
> +      license = lib.licenses.gpl3Only;
> +      maintainers = with lib.maintainers; [ caniko ];
> +      mainProgram = "vortex";
> +      platforms = ["x86_64-linux"];

The build currently uses x64 electron-builder flags and an amd64 DuckDB artifact, so [platform support remains x86_64-linux](https://github.com/NixOS/nixpkgs/blob/4d03b97ebc62118f88d90c5f2442ea9d79a5eb94/pkgs/by-name/vo/vortex/package.nix#L377-L377). Would you accept that scope for the initial package?

AI-assisted: OpenCode (Sol-6.1).
