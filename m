From: "wsipak" <wsipak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kconfig-lsp: init at 0.4.0
Date: Wed, 21 Oct 2026 19:33:54 +0000
Message-ID: <567214.rc4341105367@nixpkgs.nixlore.dev>
In-Reply-To: <567214.rc4331212003@nixpkgs.nixlore.dev>
References: <567214@nixpkgs.nixlore.dev> <567214.rc4331212003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567214#discussion_r4341105367
X-GitHub-Login: wsipak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kconfig-lsp/package.nix b/pkgs/by-name/kc/kconfig-lsp/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = {
> +    description = "A language server for the Kconfig configuration language used in Linux, Zephyr, U-Boot, coreboot, and other projects.";
> +    homepage = "https://github.com/cccheng/kconfig-lsp";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;
> +    mainProgram = "kconfig-lsp";
> +  };
> +

done
