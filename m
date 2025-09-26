From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: init at 0.0.156
Date: Fri, 26 Sep 2025 09:48:03 +0000
Message-ID: <446292.rc2381701980@nixpkgs.nixlore.dev>
In-Reply-To: <446292.patch.697e7ab15444@nixpkgs.nixlore.dev>
References: <446292@nixpkgs.nixlore.dev> <446292.patch.697e7ab15444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446292#discussion_r2381701980
X-GitHub-Login: faukah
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

Nit:
```suggestion
  passthru.updateScript = nix-update-script { };
```
