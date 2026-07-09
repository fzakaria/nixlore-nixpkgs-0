From: "id3v1669" <id3v1669@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayshot: add shell completions
Date: Thu, 09 Jul 2026 07:39:11 +0000
Message-ID: <539714.rc3549791459@nixpkgs.nixlore.dev>
In-Reply-To: <539714.rc3548246366@nixpkgs.nixlore.dev>
References: <539714@nixpkgs.nixlore.dev> <539714.rc3548246366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539714#discussion_r3549791459
X-GitHub-Login: id3v1669
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayshot/package.nix b/pkgs/by-name/wa/wayshot/package.nix
> @@ -30,6 +34,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ];
>    cargoHash = "sha256-J7ZKWx258bBCNBd061aCeKgTdcWMUF4yzAiIa9l8ZRA=";
>  
> +  postInstall = ''

That part is fine, `wayshot` has only one binary, so it should stay static. 
At least that's how other single-binary packages are handled right now.
