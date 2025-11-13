From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlequalizer: init at 1.0.0
Date: Thu, 13 Nov 2025 08:02:18 +0000
Message-ID: <459902.rc2522151985@nixpkgs.nixlore.dev>
In-Reply-To: <459902.patch.77aa2ebe23f3@nixpkgs.nixlore.dev>
References: <459902@nixpkgs.nixlore.dev> <459902.patch.77aa2ebe23f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459902#discussion_r2522151985
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlequalizer/package.nix b/pkgs/by-name/zl/zlequalizer/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    libXrandr
> +    libepoxy
> +    libjack2
> +    libxkbcommon
> +  ];
> +
> +  # JUCE dlopen's these at runtime, crashes without them
> +  NIX_LDFLAGS = lib.optionalString clangStdenv.isLinux (toString [

Same here...
