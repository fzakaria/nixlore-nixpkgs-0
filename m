From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Sun, 04 Oct 2026 18:02:07 +0000
Message-ID: <491344.rc4178715916@nixpkgs.nixlore.dev>
In-Reply-To: <491344.rc3670136398@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.rc3670136398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r4178715916
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,434 @@
> [...]
> +      MattSturgeon
> +    ];
> +    longDescription = ''
> +      Vortex's native Linux build is pre-alpha software. It lacks some of the
> +      features available in the Windows build, including complete Wine/Proton
> +      integration and portal-backed file pickers. The ArcTool and QuickBMS
> +      integrations are omitted because upstream does not provide versioned
> +      artifacts for their bundled Windows executables.

I [shortened the Linux warning and put each sentence on its own line](https://github.com/NixOS/nixpkgs/blob/4d03b97ebc62118f88d90c5f2442ea9d79a5eb94/pkgs/by-name/vo/vortex/package.nix#L386-L390). Is that sufficient for initial inclusion, or would you prefer `meta.problems`?

AI-assisted: OpenCode (Sol-6.1).
