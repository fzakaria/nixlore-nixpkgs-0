From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex-security: init at 0.1.31
Date: Wed, 16 Sep 2026 09:34:58 +0000
Message-ID: <548525.rc4024541801@nixpkgs.nixlore.dev>
In-Reply-To: <548525.rc3984194372@nixpkgs.nixlore.dev>
References: <548525@nixpkgs.nixlore.dev> <548525.rc3984194372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548525#discussion_r4024541801
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex-security/package.nix b/pkgs/by-name/co/codex-security/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +    pnpmConfigHook
> +    makeWrapper
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
> +
> +  # The prebuilt @openai/codex binary is a dynamically linked native
> +  # executable that autoPatchelfHook needs to fix up on Linux. The bundled
> +  # zsh in the codex resources links libtinfo.so.6, which ncurses provides.

Fixed in sheeeng@3ebb349782b001f3cea86a30e9e2198622285a1f.
