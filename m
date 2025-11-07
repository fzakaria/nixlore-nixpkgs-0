From: "backtail" <backtail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] millisecond: init at 0.2.0
Date: Fri, 07 Nov 2025 10:32:22 +0000
Message-ID: <458519.rc2502677411@nixpkgs.nixlore.dev>
In-Reply-To: <458519.rc2495145042@nixpkgs.nixlore.dev>
References: <458519@nixpkgs.nixlore.dev> <458519.rc2495145042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458519#discussion_r2502677411
X-GitHub-Login: backtail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millisecond/package.nix b/pkgs/by-name/mi/millisecond/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-SMGcSlbOfBX5gAwB7CaHRthf9EN5QWAN9ZzrcbQXtm8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    wrapGAppsHook4
> +  ];

could add it, no problem
