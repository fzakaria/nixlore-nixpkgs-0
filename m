From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcal: modernize
Date: Sun, 06 Sep 2026 03:30:22 +0000
Message-ID: <560388.rc3942832094@nixpkgs.nixlore.dev>
In-Reply-To: <560388.patch.8dea5bc2c8a1@nixpkgs.nixlore.dev>
References: <560388@nixpkgs.nixlore.dev> <560388.patch.8dea5bc2c8a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560388#discussion_r3942832094
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcal/package.nix b/pkgs/by-name/bc/bcal/package.nix
> @@ -29,6 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
>      python3Packages.pytestCheckHook
>    ];
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
>    enabledTestPaths = [ "test.py" ];

```suggestion
passthru.updateScript = gitUpdater {};
```
