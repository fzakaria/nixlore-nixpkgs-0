From: "Rixxc" <Rixxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rememory: init at 0.0.7
Date: Wed, 11 Feb 2026 18:58:04 +0000
Message-ID: <489136.rc2794938447@nixpkgs.nixlore.dev>
In-Reply-To: <489136.rc2793949419@nixpkgs.nixlore.dev>
References: <489136@nixpkgs.nixlore.dev> <489136.rc2793949419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489136#discussion_r2794938447
X-GitHub-Login: Rixxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rememory/package.nix b/pkgs/by-name/re/rememory/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    "-X main.version=v${finalAttrs.version}"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://eljojo.github.io/rememory";
> +    description = "This is a tool that encrypts files and splits the decryption key among trusted friends using Shamir's Secret Sharing";

Thank you. I resolved it
