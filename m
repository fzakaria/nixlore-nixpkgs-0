From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediafire_rs: init at 0.2.3
Date: Sat, 21 Nov 2026 22:57:28 +0000
Message-ID: <591453.rc4655425485@nixpkgs.nixlore.dev>
In-Reply-To: <591453.patch.aff6b7f49fe8@nixpkgs.nixlore.dev>
References: <591453@nixpkgs.nixlore.dev> <591453.patch.aff6b7f49fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591453#discussion_r4655425485
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediafire_rs/package.nix b/pkgs/by-name/me/mediafire_rs/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

Please set a `meta.platforms` for the supported platforms.
