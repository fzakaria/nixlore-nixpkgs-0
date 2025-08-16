From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projclean: init at 0.8.0
Date: Sat, 16 Aug 2025 07:32:17 +0000
Message-ID: <434163.rc2280295073@nixpkgs.nixlore.dev>
In-Reply-To: <434163@nixpkgs.nixlore.dev>
References: <434163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434163#discussion_r2280295073
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projclean/default.nix b/pkgs/by-name/pr/projclean/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Project dependencies & build artifacts cleanup tool.";

```suggestion
    description = "Project dependencies & build artifacts cleanup tool";
```
Not end with a period
