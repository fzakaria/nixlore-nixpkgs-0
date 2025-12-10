From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu: 1.10.8 -> 1.11.1
Date: Wed, 10 Dec 2025 17:28:09 +0000
Message-ID: <469428.rc2607576711@nixpkgs.nixlore.dev>
In-Reply-To: <469428.patch.35f532c9d797@nixpkgs.nixlore.dev>
References: <469428@nixpkgs.nixlore.dev> <469428.patch.35f532c9d797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469428#discussion_r2607576711
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
> @@ -53,8 +58,17 @@ let
> [...]
> +
> +    nativeCheckInputs = [
> +      writableTmpDirAsHomeHook
> +      versionCheckHook
> +    ];
> +
> +    doInstallCheck = true;
> +    versionCheckProgramArg = "version";

Can explain this in short? Why is __darwinAllowLocalNetworking needed and the rest.
