From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symposium: init at 0.5.1
Date: Sat, 24 Oct 2026 13:30:55 +0000
Message-ID: <577716.rc4367271872@nixpkgs.nixlore.dev>
In-Reply-To: <577716.patch.7e732dbd04ca@nixpkgs.nixlore.dev>
References: <577716@nixpkgs.nixlore.dev> <577716.patch.7e732dbd04ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577716#discussion_r4367271872
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/symposium/package.nix b/pkgs/by-name/sy/symposium/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nativeCheckInputs = [
> +    gitMinimal
> +  ];
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "--version";

```suggestion
```
That's the default
