From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayshot: add shell completions
Date: Thu, 09 Jul 2026 07:33:08 +0000
Message-ID: <539714.rc3549750189@nixpkgs.nixlore.dev>
In-Reply-To: <539714.rc3548246366@nixpkgs.nixlore.dev>
References: <539714@nixpkgs.nixlore.dev> <539714.rc3548246366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539714#discussion_r3549750189
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayshot/package.nix b/pkgs/by-name/wa/wayshot/package.nix
> @@ -30,6 +34,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ];
>    cargoHash = "sha256-J7ZKWx258bBCNBd061aCeKgTdcWMUF4yzAiIa9l8ZRA=";
>  
> +  postInstall = ''

Thanks, I'll correct it. Do you think I should also make the "wayshot" string a variable like in the package you linked?
