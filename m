From: "Yus314" <Yus314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kasane: init at 0.6.0
Date: Mon, 06 Apr 2026 11:10:35 +0000
Message-ID: <504588.rc3039146323@nixpkgs.nixlore.dev>
In-Reply-To: <504588.rc3038125102@nixpkgs.nixlore.dev>
References: <504588@nixpkgs.nixlore.dev> <504588.rc3038125102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504588#discussion_r3039146323
X-GitHub-Login: Yus314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kasane/package.nix b/pkgs/by-name/ka/kasane/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    libxkbcommon
> +    libx11
> +    libxcursor
> +    libxrandr
> +    libxi
> +    fontconfig
> +    freetype
> +  ];

Done — sorted both `buildInputs` and `nativeBuildInputs` alphabetically in b8aa8a8.
