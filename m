From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos-needsreboot: init at 0.2.2
Date: Mon, 01 Dec 2025 03:01:27 +0000
Message-ID: <466639.rc2575483801@nixpkgs.nixlore.dev>
In-Reply-To: <466639@nixpkgs.nixlore.dev>
References: <466639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466639#discussion_r2575483801
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-needsreboot/package.nix b/pkgs/by-name/ni/nixos-needsreboot/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  versionCheckHook = true;
> +  nativeInstallCheckInputs = [ lib.versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +
> +  meta = {
> +    description = "Determine whether a NixOS system requires a reboot based on kernel and service changes";
> +    homepage = "https://github.com/fredclausen/nixos-needsreboot";
> +    license = lib.licenses.gpl2;

Should state `Only` or `Plus`
