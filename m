From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] age-plugin-tpm: use finalAttrs
Date: Wed, 28 Jan 2026 08:14:28 +0000
Message-ID: <484132.rc2735379987@nixpkgs.nixlore.dev>
In-Reply-To: <484132.patch.411026066a61@nixpkgs.nixlore.dev>
References: <484132@nixpkgs.nixlore.dev> <484132.patch.411026066a61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484132#discussion_r2735379987
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-tpm/package.nix b/pkgs/by-name/ag/age-plugin-tpm/package.nix
> @@ -30,6 +30,7 @@ buildGoModule rec {
>      swtpm
>    ];
>    nativeInstallCheckInputs = [ versionCheckHook ];
> +  doVersionCheck = true;

This isn't defined anywhere in `nixpkgs`
