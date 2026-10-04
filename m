From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Sun, 04 Oct 2026 18:02:13 +0000
Message-ID: <491344.rc4178716212@nixpkgs.nixlore.dev>
In-Reply-To: <491344.rc3684767096@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.rc3684767096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r4178716212
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,434 @@
> [...]
> +    })
> +  ];
> +
> +  meta = {
> +    description = "Open-source mod manager from Nexus Mods";
> +    homepage = "https://github.com/Nexus-Mods/Vortex";
> +    changelog = "https://github.com/Nexus-Mods/Vortex/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;

Added [`unfreeRedistributable` to the package license](https://github.com/NixOS/nixpkgs/blob/4d03b97ebc62118f88d90c5f2442ea9d79a5eb94/pkgs/by-name/vo/vortex/package.nix#L372-L376) and to the 7z archive metadata. Replacing the bundled archive with Nixpkgs 7zip remains a follow-up.

AI-assisted: OpenCode (Sol-6.1).
