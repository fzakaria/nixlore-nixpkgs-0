From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustnet: init at 1.2.0
Date: Tue, 23 Sep 2025 06:23:27 +0000
Message-ID: <445289.rc2371280270@nixpkgs.nixlore.dev>
In-Reply-To: <445289.patch.44ad1666bc1e@nixpkgs.nixlore.dev>
References: <445289@nixpkgs.nixlore.dev> <445289.patch.44ad1666bc1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445289#discussion_r2371280270
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustnet/package.nix b/pkgs/by-name/ru/rustnet/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  updateScript = nix-update-script { };
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  nativeBuildInputs = [

```suggestion
```
