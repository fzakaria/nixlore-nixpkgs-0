From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mockoon: 9.6.1 -> 9.11.0
Date: Tue, 08 Dec 2026 20:06:32 +0000
Message-ID: <598877.rc4846973855@nixpkgs.nixlore.dev>
In-Reply-To: <598877.patch.65cd52a0b664@nixpkgs.nixlore.dev>
References: <598877@nixpkgs.nixlore.dev> <598877.patch.65cd52a0b664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598877#discussion_r4846973855
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mockoon/package.nix b/pkgs/by-name/mo/mockoon/package.nix
> @@ -2,24 +2,32 @@
> [...]
>  
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "^v([0-9.]+)$"
> +    ];
> +  };
> +

Why do we need a custom update script?
