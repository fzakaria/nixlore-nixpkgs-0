From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] install-nothing: init at 0.3.0
Date: Sun, 23 Nov 2025 12:38:11 +0000
Message-ID: <463934.rc2554047971@nixpkgs.nixlore.dev>
In-Reply-To: <463934.patch.2f33bee583a7@nixpkgs.nixlore.dev>
References: <463934@nixpkgs.nixlore.dev> <463934.patch.2f33bee583a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463934#discussion_r2554047971
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-nothing/package.nix b/pkgs/by-name/in/install-nothing/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Installation simulator";

```suggestion
    description = "Terminal application that simulates installing things but doesn't actually install anything";
```
