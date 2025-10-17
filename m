From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: init at 0.0.156
Date: Fri, 17 Oct 2025 08:10:59 +0000
Message-ID: <446292.rc2438782030@nixpkgs.nixlore.dev>
In-Reply-To: <446292.rc2381701980@nixpkgs.nixlore.dev>
References: <446292@nixpkgs.nixlore.dev> <446292.rc2381701980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446292#discussion_r2438782030
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "--version";
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };

Closing this discussion in favor of https://github.com/NixOS/nixpkgs/commit/1543459f99c6989415a5600a0684ebad77bf4a27
