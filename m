From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byterover-cli: init at 3.16.1
Date: Mon, 07 Sep 2026 08:48:12 +0000
Message-ID: <533625.rc3948024086@nixpkgs.nixlore.dev>
In-Reply-To: <533625.rc3942929511@nixpkgs.nixlore.dev>
References: <533625@nixpkgs.nixlore.dev> <533625.rc3942929511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533625#discussion_r3948024086
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/byterover-cli/package.nix b/pkgs/by-name/by/byterover-cli/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +
> +  meta = {
> +    description = "Portable memory layer for AI coding agents";
> +    homepage = "https://byterover.dev";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.elastic20;

Yes, it's now fully open source. Previously its dependency was closed-source, which prevented a source build; that has since been fixed, and the package now builds from source. I've also added the license source link above the license field.
