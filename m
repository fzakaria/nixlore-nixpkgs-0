From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fatou: init at 0.6.0
Date: Sat, 25 Jul 2026 18:14:07 +0000
Message-ID: <545404.rc3650727160@nixpkgs.nixlore.dev>
In-Reply-To: <545404.patch.f29c2fe3cc05@nixpkgs.nixlore.dev>
References: <545404@nixpkgs.nixlore.dev> <545404.patch.f29c2fe3cc05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545404#discussion_r3650727160
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fatou/package.nix b/pkgs/by-name/fa/fatou/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];

```suggestion
  ];
  
  doInstallCheck = true;
```
