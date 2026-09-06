From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byterover-cli: init at 3.16.1
Date: Sun, 06 Sep 2026 04:34:23 +0000
Message-ID: <533625.rc3942937768@nixpkgs.nixlore.dev>
In-Reply-To: <533625.rc3942929511@nixpkgs.nixlore.dev>
References: <533625@nixpkgs.nixlore.dev> <533625.rc3942929511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533625#discussion_r3942937768
X-GitHub-Login: Prince213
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

Seems that the corresponding repository is https://github.com/campfirein/byterover-cli?  If so can you add a comment here?


```suggestion
    # https://github.com/campfirein/byterover-cli/blob/main/LICENSE
    license = lib.licenses.elastic20;
```
