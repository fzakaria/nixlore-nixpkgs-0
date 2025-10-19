From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odiff: init at 4.3.2
Date: Sun, 19 Oct 2025 07:49:51 +0000
Message-ID: <453180.rc2442857172@nixpkgs.nixlore.dev>
In-Reply-To: <453180.patch.76b61d64c1a9@nixpkgs.nixlore.dev>
References: <453180@nixpkgs.nixlore.dev> <453180.patch.76b61d64c1a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453180#discussion_r2442857172
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odiff/package.nix b/pkgs/by-name/od/odiff/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  doInstallCheck = true;
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +
> +  meta = {
> +    homepage = "https://github.com/dmtrKovalenko/odiff";
> +    description = "A very fast SIMD-first image comparison library";

```suggestion
    description = "SIMD-first image comparison library";
```
