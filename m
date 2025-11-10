From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lexy: init at 0.5.1
Date: Mon, 10 Nov 2025 18:37:49 +0000
Message-ID: <458137.rc2511581467@nixpkgs.nixlore.dev>
In-Reply-To: <458137.patch.ad1e1b09112a@nixpkgs.nixlore.dev>
References: <458137@nixpkgs.nixlore.dev> <458137.patch.ad1e1b09112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458137#discussion_r2511581467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lexy/package.nix b/pkgs/by-name/le/lexy/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Lexy is a lightweight CLI tool that fetches programming tutorials from \"Learn X in Y Minutes\" directly into your terminal. Quickly search, learn, and reference code examples without leaving your workflow";

description is a bit long. I would recommend to remove the program name itself as descriptions are never shown standalone and probably the 2nd sentence.
