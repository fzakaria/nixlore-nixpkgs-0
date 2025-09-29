From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infat: init at 3.0.3
Date: Mon, 29 Sep 2025 08:37:30 +0000
Message-ID: <447113.rc2387143010@nixpkgs.nixlore.dev>
In-Reply-To: <447113.patch.0f14469e1d2f@nixpkgs.nixlore.dev>
References: <447113@nixpkgs.nixlore.dev> <447113.patch.0f14469e1d2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447113#discussion_r2387143010
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/infat/package.nix b/pkgs/by-name/in/infat/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A command line tool to set default openers for file formats and url schemes on macos";

```suggestion
    description = "Command line tool to set default openers for file formats and url schemes on macOS";
```
