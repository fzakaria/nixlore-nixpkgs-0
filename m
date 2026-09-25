From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grut: init at 0.10.0
Date: Fri, 25 Sep 2026 19:41:05 +0000
Message-ID: <566488.rc4108027722@nixpkgs.nixlore.dev>
In-Reply-To: <566488.patch.1cb32f6416e0@nixpkgs.nixlore.dev>
References: <566488@nixpkgs.nixlore.dev> <566488.patch.1cb32f6416e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566488#discussion_r4108027722
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grut/package.nix b/pkgs/by-name/gr/grut/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +      --zsh <($out/bin/grut completion zsh)
> +  '';
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +

```suggestion
  passthru.updateScript = nix-update-script { };

  __darwinAllowLocalNetworking = true;
```
