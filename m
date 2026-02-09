From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] color-lsp: init at 0.2.2
Date: Mon, 09 Feb 2026 17:37:48 +0000
Message-ID: <481689.rc2783763070@nixpkgs.nixlore.dev>
In-Reply-To: <481689.patch.21f5ffe36ce8@nixpkgs.nixlore.dev>
References: <481689@nixpkgs.nixlore.dev> <481689.patch.21f5ffe36ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481689#discussion_r2783763070
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/color-lsp/package.nix b/pkgs/by-name/co/color-lsp/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    "color-lsp"
> +  ];
> +
> +  meta = {
> +    description = "A document color language server supporting HEX, RGB, HSL, and named colors";
> +    homepage = "https://github.com/huacnlee/color-lsp";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ tonybutt ];

Please add `matthiasbeyer` here.
Don't forget to format the codebase for this package after you added me 😉
