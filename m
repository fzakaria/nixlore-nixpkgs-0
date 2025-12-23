From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziFlavors.gruvbox-dark: init
Date: Tue, 23 Dec 2025 12:44:34 +0000
Message-ID: <473362.rc2643076597@nixpkgs.nixlore.dev>
In-Reply-To: <473362.patch.a0877fad588b@nixpkgs.nixlore.dev>
References: <473362@nixpkgs.nixlore.dev> <473362.patch.a0877fad588b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473362#discussion_r2643076597
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/flavors/gruvbox-dark/default.nix b/pkgs/by-name/ya/yazi/flavors/gruvbox-dark/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +    rev = "91fdfa70f6d593934e62aba1e449f4ec3d3ccc90";
> +    hash = "sha256-RWqyAdETD/EkDVGcnBPiMcw1mSd78Aayky9yoxSsry4=";
> +  };
> +  installPhase = ''
> +    mkdir -p $out
> +    cp $src/* $out/
> +  '';
> +}

```suggestion
  meta = { ... };
}
```
