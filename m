From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Sun, 04 Oct 2026 18:01:24 +0000
Message-ID: <491344.rc4178713858@nixpkgs.nixlore.dev>
In-Reply-To: <491344.rc2818210091@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.rc2818210091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r4178713858
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,284 @@
> [...]
> +        comment = "Mod manager from Nexus Mods";
> +        exec = "vortex --download %u";
> +        icon = "vortex";
> +        startupWMClass = "Vortex";
> +        categories = ["Game"];
> +        mimeTypes = ["x-scheme-handler/nxm"];
> +      })
> +    ];

The [main desktop entry](https://github.com/NixOS/nixpkgs/blob/4d03b97ebc62118f88d90c5f2442ea9d79a5eb94/pkgs/by-name/vo/vortex/package.nix#L336-L342) runs `vortex` without `--download`. The hidden NXM entry runs `vortex-nxm %u`. Hosted packaging tests check the desktop ID and URL forwarding.

AI-assisted: OpenCode (Sol-6.1).
