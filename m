From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] age-plugin-tpm: fix version
Date: Tue, 27 Jan 2026 22:46:35 +0000
Message-ID: <484081.rc2734118222@nixpkgs.nixlore.dev>
In-Reply-To: <484081.rc2731823633@nixpkgs.nixlore.dev>
References: <484081@nixpkgs.nixlore.dev> <484081.rc2731823633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484081#discussion_r2734118222
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-tpm/package.nix b/pkgs/by-name/ag/age-plugin-tpm/package.nix
> @@ -28,6 +29,7 @@ buildGoModule rec {
>      age
>      swtpm
>    ];
> +  nativeInstallCheckInputs = [ versionCheckHook ];

@jpds added in #484132
