From: "poach3r" <poach3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] es-de: init at 3.4.1
Date: Fri, 14 Aug 2026 22:37:10 +0000
Message-ID: <552778.rc3787585179@nixpkgs.nixlore.dev>
In-Reply-To: <552778.rc3787237472@nixpkgs.nixlore.dev>
References: <552778@nixpkgs.nixlore.dev> <552778.rc3787237472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552778#discussion_r3787585179
X-GitHub-Login: poach3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/es-de/package.nix b/pkgs/by-name/es/es-de/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "sha256-PGGkTXONVRY9qljt5wcgtCWg32JGDATcI908pYZyNYE=";
> +  };
> +
> +  appimageContents = appimageTools.extract {
> +    inherit pname version src;
> +  };
> +in
> +appimageTools.wrapType2 {

I'm using finalAttrs now (forgot that was a thing), but I'm still using a `let-in` in `extraInstallCommands` so I don't need to extract the AppImage twice, is that fine?
