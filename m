From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdcc-cli: init at 0.1.0
Date: Thu, 24 Jul 2025 01:43:34 +0000
Message-ID: <427799.rc2227098423@nixpkgs.nixlore.dev>
In-Reply-To: <427799.patch.05c9cbdbc5d7@nixpkgs.nixlore.dev>
References: <427799@nixpkgs.nixlore.dev> <427799.patch.05c9cbdbc5d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427799#discussion_r2227098423
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdcc-cli/package.nix b/pkgs/by-name/xd/xdcc-cli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "xdcc-cli";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-rPMerxQLB+/S3FtM4e5lCk0yAOUtWRhA8debwxbqmNI=";
> +  };
> +
> +  cargoHash = "sha256-qAQkKGyLEUR4Pf5KVjqBsdyFxsgD/docRWKrQsf7KVo=";
> +
> +  nativeCheckInputs = [ versionCheckHook ];

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;
```
