From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: init at 0.0.156
Date: Fri, 26 Sep 2025 10:07:34 +0000
Message-ID: <446292.rc2381790067@nixpkgs.nixlore.dev>
In-Reply-To: <446292.rc2381701980@nixpkgs.nixlore.dev>
References: <446292@nixpkgs.nixlore.dev> <446292.rc2381701980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446292#discussion_r2381790067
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

I avoid the flattened style because the `passthru` section is often updated by custom updaters and package tests. I understand that `nixfmt` accepts both styles without violation.
