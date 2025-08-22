From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Implement the "Ventoy Compatible" protocol
Date: Fri, 22 Aug 2025 15:18:38 +0000
Message-ID: <435753.rc2294027750@nixpkgs.nixlore.dev>
In-Reply-To: <435753.rc2293748905@nixpkgs.nixlore.dev>
References: <435753@nixpkgs.nixlore.dev> <435753.rc2293748905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435753#discussion_r2294027750
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/ventoy-compat-protocol/package.nix b/pkgs/by-name/ve/ventoy-compat-protocol/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    udevCheckHook
> +    pkg-config
> +  ];
> +  buildInputs = [ systemd ];
> +  doInstallCheck = true;
> +  dontCargoInstall = true;
> +
> +  RUSTC_BOOTSTRAP = true;

Fair, I only used it for the `ascii::Char` stuff, but doing the same stuff without that probably isn't too bad.
